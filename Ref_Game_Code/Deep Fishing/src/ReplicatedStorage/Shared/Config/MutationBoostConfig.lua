-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Time = require(ReplicatedStorage.Shared.Modules.Time)
local t1 = {
    DefaultMultiplier = 2,
    MaxMultiplier = 10,
    Boostable = {
        Gold = {
            DisplayName = "Gold Rush",
            Color = "#FFC828"
        },
        Diamond = {
            DisplayName = "Diamond Rush",
            Color = "#96EBFF"
        }
    },
    MultiplierAttribute = function(p1) -- MultiplierAttribute | line: 30
        return "MutationBoost_" .. p1
    end,
    EndAttribute = function(p2) -- EndAttribute | line: 34
        return "MutationBoostEnd_" .. p2
    end
}

function t1.MultiplierFor(p3) -- line: 38
    -- upvalues: Time (copy), t1 (copy)
    local v1 = tonumber(workspace:GetAttribute(t1.MultiplierAttribute(p3)))
    local v2 = tonumber(workspace:GetAttribute(t1.EndAttribute(p3)))

    if v1 and v2 and v1 > 1 and Time.Now() < v2 then
        return v1
    end

    return 1
end

function t1.Remaining(p4) -- line: 47
    -- upvalues: Time (copy), t1 (copy)
    return (math.max((tonumber(workspace:GetAttribute(t1.EndAttribute(p4))) or 0) - Time.Now(), 0))
end

function t1.Open(p5, p6, p7) -- line: 52
    -- upvalues: t1 (copy)
    workspace:SetAttribute(t1.MultiplierAttribute(p5), (math.clamp(p6, 1, t1.MaxMultiplier)))
    workspace:SetAttribute(t1.EndAttribute(p5), p7)
end

function t1.Close(p8) -- line: 60
    -- upvalues: t1 (copy)
    workspace:SetAttribute(t1.MultiplierAttribute(p8), nil)
    workspace:SetAttribute(t1.EndAttribute(p8), nil)
end

return t1
