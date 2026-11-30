-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    AwayDays = 7,
    MinLevel = 5,
    ExpireDays = 7,
    Days = {
        {
            Rewards = {
                {
                    Type = "Potion",
                    Name = "Luck",
                    Duration = 1800
                }
            }
        },
        {
            Rewards = {
                {
                    Type = "Chest",
                    Name = "Godly Lucky Chest",
                    Amount = 1
                }
            }
        },
        {
            Rewards = {
                {
                    Type = "Summon",
                    Name = "Glacier Heart",
                    Amount = 1
                }
            }
        }
    },
    DayIndex = function(p1) -- DayIndex | line: 28
        return (math.floor(p1 / 86400))
    end
}

function t1.AwaySeconds() -- line: 32
    -- upvalues: t1 (copy)
    return t1.AwayDays * 86400
end

function t1.ExpireSeconds() -- line: 36
    -- upvalues: t1 (copy)
    return t1.ExpireDays * 86400
end

function t1.CanClaim(p2, p3) -- line: 40
    -- upvalues: t1 (copy)
    local ComebackStage = p2 and p2.ComebackStage or 0

    if not (ComebackStage < 1) and t1.Days[ComebackStage] then
        return t1.DayIndex(p3) > (p2.ComebackClaimDay or 0)
    end

    return false
end

return t1
