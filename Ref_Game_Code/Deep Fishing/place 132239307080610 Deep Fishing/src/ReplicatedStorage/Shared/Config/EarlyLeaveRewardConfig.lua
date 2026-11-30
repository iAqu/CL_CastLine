-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    CageName = "Fish Cage",
    MaxSecondsPlayed = 900,
    BaitTier = 0.5,
    LuckPotion = "StayLuck",
    LuckGraceSeconds = 60,
    ThrowDistance = 100,
    CageDistance = 10,
    LookSeconds = 0.85,
    HoldSeconds = 0.7,
    TensionSeconds = 3.3,
    RiseSeconds = 1.1,
    CageSeconds = 1,
    RevealSeconds = 1,
    GlideSeconds = 1.2,
    Coins = { 6, 10 },
    BaitAmount = { 2, 4 },
    ChestDrop = {
        Item = "Mythical Lucky Chest",
        DelaySeconds = 10,
        Distance = 95,
        Scale = 8,
        OddsMultiplier = 3,
        BoostSeconds = 300,
        WindowSeconds = 600,
        Visual = {
            DropHeight = 70,
            FloatDip = 7,
            FloatRock = 4,
            SinkDepth = 55
        }
    }
}

function t1.CanRun(p1) -- line: 50
    -- upvalues: t1 (copy)
    if p1 and not p1.IsEarlyLeaveRewardClaimed and not p1.IsEarlyLeaveRewardSeen then
        local v1 = p1.Stats and p1.Stats.SecondsPlayed or 0

        return v1 < t1.MaxSecondsPlayed
    end

    return false
end

function t1.CanGrantLuck(p2) -- line: 59
    -- upvalues: t1 (copy)
    local v2, v3

    if p2 and p2.Stats then
        local SecondsPlayed = p2.Stats.SecondsPlayed

        if SecondsPlayed then
            v2 = SecondsPlayed
            v3 = true
        else
            v3 = false
        end
    else
        v3 = false
    end

    if not v3 then
        v2 = 0
    end

    return v2 < t1.MaxSecondsPlayed + t1.LuckGraceSeconds
end

function t1.CanClaim(p3) -- line: 65
    if p3 ~= nil and p3.IsEarlyLeaveRewardSeen == true then
        return not p3.IsEarlyLeaveRewardClaimed
    end

    return false
end

return t1
