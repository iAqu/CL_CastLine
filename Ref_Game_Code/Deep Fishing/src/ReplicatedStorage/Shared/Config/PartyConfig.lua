-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    MaxMembers = 4,
    XPPerMember = 5,
    LuckPerMember = 2.5,
    Statuses = {
        Wandering = "Wandering 🚶",
        Fishing = "Fishing 🎣",
        AFK = "AFK 😴",
        Selling = "Selling 💰",
        Upgrading = "Upgrading ⬆️",
        Baits = "Buying Baits 🪱",
        Rods = "Buying Rods 🪝",
        Traveling = "Traveling 🌀",
        Shopping = "Shopping 🛍️",
        Settings = "Refining Settings ⚙️"
    },
    DefaultStatus = "Wandering"
}

local function extras(p1) -- line: 23
    return (math.max((p1 or 0) - 1, 0))
end

t1.LuckBonus = function(p2) -- line: 27
    -- upvalues: t1 (copy)
    return math.max((p2 or 0) - 1, 0) * t1.LuckPerMember / 100
end

t1.XPMultiplier = function(p3) -- line: 31
    -- upvalues: t1 (copy)
    return 1 + math.max((p3 or 0) - 1, 0) * t1.XPPerMember / 100
end

return t1
