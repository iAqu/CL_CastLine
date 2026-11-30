-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local PetBoostConfig = require(script.Parent.PetBoostConfig)
local t1 = {
    Enabled = true,
    RestSeconds = 2,
    TripScale = 2,
    RetrySeconds = 5,
    FullNoticeSeconds = 180,
    Styles = {
        ["Golden Retriever"] = {
            Style = "Retriever",
            Duration = 13
        },
        Wolf = {
            Style = "Wolf",
            Duration = 14
        },
        Lion = {
            Style = "Lion",
            Duration = 13
        },
        Gorilla = {
            Style = "Gorilla",
            Duration = 14
        },
        Elephant = {
            Style = "Elephant",
            Duration = 14
        },
        ["Saber-Toothed Tiger"] = {
            Style = "Tiger",
            Duration = 11
        },
        Kitsune = {
            Style = "Kitsune",
            Duration = 14
        },
        ["Inferno Dragon"] = {
            Style = "Dragon",
            Duration = 18
        },
        Brachiosaurus = {
            Style = "Elephant",
            Duration = 14
        },
        ["T-Rex"] = {
            Style = "Tiger",
            Duration = 11
        },
        Bat = {
            Style = "Dragon",
            Duration = 16
        },
        Cerberus = {
            Style = "Wolf",
            Duration = 14
        },
        ["Triple Cobra"] = {
            Style = "Lion",
            Duration = 13
        },
        Simurgh = {
            Style = "Dragon",
            Duration = 16
        },
        Mammoth = {
            Style = "Elephant",
            Duration = 14
        },
        ["Lava Pie Tortoise"] = {
            Style = "Elephant",
            Duration = 14
        },
        ["Drumstick Dragon"] = {
            Style = "Dragon",
            Duration = 18
        },
        ["Corn Scorpion"] = {
            Style = "Lion",
            Duration = 13
        }
    }
}

function t1.StyleOf(p1) -- line: 52
    -- upvalues: t1 (copy)
    return if p1 then t1.Styles[p1] else nil
end

t1.Plans = {}

function t1.PlanFor(p2) -- line: 65
    -- upvalues: t1 (copy)
    return if p2 then t1.Plans[p2] else nil
end

for v1, v2 in pairs(PetBoostConfig.Fishing) do
    local v3 = t1.Styles[v1]

    if v3 then
        if not (v2.PerMinute <= 0) then
            local v6 = t1.TripScale * math.max(1, (math.floor(v2.PerMinute * (v3.Duration + t1.RestSeconds) / 60 + 0.5)))
            local v7 = 60 * v6 / v2.PerMinute

            t1.Plans[v1] = {
                Haul = v6,
                Cycle = v7,
                Duration = math.min(v3.Duration, v7 - t1.RestSeconds)
            }
        end
    else
        warn(string.format("pet_fishing_no_style: %s", v1))
    end
end

return t1
