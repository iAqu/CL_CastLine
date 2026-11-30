-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    ItemName = "Pufferfish",
    Cash = 25000,
    SecondsToBeEligable = 900,
    PermanentLuckBoost = 0.05,
    Bait = {
        Name = "Solar Bait",
        Amount = 3
    }
}

function t1.LuckFor(p1) -- line: 12
    -- upvalues: t1 (copy)
    local v1 = p1 and p1.Referral

    if v1 and v1.IsClaimed then
        return t1.PermanentLuckBoost
    end

    return 0
end

return t1
