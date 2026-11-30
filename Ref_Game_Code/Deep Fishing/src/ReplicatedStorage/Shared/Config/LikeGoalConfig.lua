-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    UniverseId = 10526853622,
    MinLevel = 5,
    PollInterval = 60,
    Tiers = {
        {
            UpTo = 1000,
            Every = 10
        },
        {
            UpTo = 25000,
            Every = 25
        },
        {
            UpTo = 50000,
            Every = 50
        },
        {
            UpTo = 1E+05,
            Every = 100
        },
        {
            UpTo = 250000,
            Every = 250
        },
        {
            UpTo = 1e999,
            Every = 500
        }
    },
    Reward = {
        Type = "Exclusive",
        Name = "Like Gift",
        Amount = 1
    },
    Proxies = {
        {
            Url = "https://script.google.com/macros/s/AKfycbyJ0ODtqM1rG8aKkuGDey51PJp6UMQGew3I02AAsP06ODaBTCJ5Q5L6ubqx1sMikitB/exec?q=",
            Wraps = true
        }
    }
}

function t1.StepFor(p1) -- line: 37
    -- upvalues: t1 (copy)
    for _, v1 in ipairs(t1.Tiers) do
        if p1 < v1.UpTo then
            return v1.Every
        end
    end

    return t1.Tiers[#t1.Tiers].Every
end

function t1.GoalOf(p2) -- line: 47
    -- upvalues: t1 (copy)
    return p2 - p2 % t1.StepFor(p2)
end

function t1.TargetOf(p3) -- line: 53
    -- upvalues: t1 (copy)
    return t1.GoalOf(p3) + t1.StepFor(p3)
end

return t1
