-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Time = require(ReplicatedStorage.Shared.Modules.Time)
local t1 = {
    NameAttribute = "EventFish",
    UntilAttribute = "EventFishUntil",
    DefaultMinutes = 5,
    MinDepthRarity = "Secret",
    Chance = 5E-04,
    ChanceMax = 0.005,
    ServerLuckExponent = 0.5,
    ForceOnDev = true
}

function t1.ActiveName() -- line: 21
    -- upvalues: Time (copy), t1 (copy)
    local Attribute = workspace:GetAttribute(t1.NameAttribute)
    local v1 = tonumber(workspace:GetAttribute(t1.UntilAttribute))

    return if type(Attribute) == "string" and Attribute ~= "" and v1 and not (v1 <= Time.Now()) then Attribute else nil
end

function t1.Remaining() -- line: 33
    -- upvalues: Time (copy), t1 (copy)
    local v2 = tonumber(workspace:GetAttribute(t1.UntilAttribute))

    if not v2 then
        return 0
    end

    return (math.max(v2 - Time.Now(), 0))
end

function t1.Roll(p1, p2) -- line: 41
    -- upvalues: t1 (copy)
    local v4 = t1.ActiveName()

    if not v4 then
        return nil
    end

    if not t1.ForceOnDev or game.PlaceId ~= require(script.Parent).PlaceIds.Tester.Place then
        if (p2 or 0) <= 0 then
            return nil
        end

        local v6 = math.max(p1 or 1, 1)
        local v7 = tonumber(workspace:GetAttribute("ServerLuck")) or 1

        if v7 > 1 then
            v6 = math.max(v6 / v7, 1) * v7 ^ t1.ServerLuckExponent
        end

        if math.min(t1.Chance * v6, t1.ChanceMax) <= math.random() then
            return nil
        end
    end

    return v4
end

function t1.Open(p3, p4) -- line: 66
    -- upvalues: t1 (copy)
    workspace:SetAttribute(t1.NameAttribute, p3)
    workspace:SetAttribute(t1.UntilAttribute, p4)
end

function t1.Close() -- line: 71
    -- upvalues: t1 (copy)
    workspace:SetAttribute(t1.NameAttribute, nil)
    workspace:SetAttribute(t1.UntilAttribute, nil)
end

return t1
