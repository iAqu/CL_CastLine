-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Key = "Lava Key",
    World = "World 4",
    Keeper = "NPC_ForgeKeeper",
    TalkRadius = 25,
    GateSlide = 6.5,
    SubWorld = "World_4_Volcano",
    Levers = 4,
    LeverAttribute = "VolcanoLevers",
    LeverRadius = 12,
    Pulled = function(p1, p2) -- Pulled | line: 28
        return (bit32.btest(p1 or 0, 2 ^ (p2 - 1)))
    end
}

function t1.Count(p3) -- line: 32
    -- upvalues: t1 (copy)
    local Levers = t1.Levers
    local n1 = 0

    for i = 1, Levers do
        if t1.Pulled(p3, i) then
            n1 += 1
        end
    end

    return n1
end

function t1.AllPulled(p4) -- line: 42
    -- upvalues: t1 (copy)
    return t1.Count(p4) == t1.Levers
end

t1.Slots = { "Emberback Caldera", "Anvilhead Forgeshark", "Cindermaw Angler", "Anchorbone Reaper" }
t1.LegacySlots = {}

function t1.Filled(p5, p6) -- line: 54
    -- upvalues: t1 (copy)
    local v3 = p5 and p5["Slot" .. p6]

    if v3 == nil then
        return false
    end

    if v3 == t1.Slots[p6] then
        return true
    end

    return v3 == t1.LegacySlots[p6]
end

t1.Room = "Rotunda"
t1.Rod = "Magma Rod"
t1.SlotRadius = 16
t1.PedestalRadius = 18
t1.Hazards = {
    CollapseHold = 1.2,
    CollapseSink = 0.9,
    CollapseBack = 3.5,
    TideCycle = 8,
    TideWarn = 1.5,
    TideRise = 0.5,
    TideHold = 1.2,
    TideStagger = 0.6,
    GeyserCycle = 3,
    GeyserWarn = 0.9,
    GeyserBlast = 0.9,
    GeyserApex = 6,
    BarSpeed = 1.2,
    BarLength = 13.6,
    BarDamage = 30,
    BarKnock = 45,
    FallCycle = 4.4,
    FallOn = 2.2,
    FallWarn = 0.7,
    BombInterval = 1.6,
    BombWarn = 1.3,
    BombFlight = 0.9,
    BombBurn = 0.8,
    BombGone = 2.6,
    BombDamage = 40,
    BombRadius = 5,
    HammerCycle = 2.8,
    HammerShake = 0.6,
    HammerSlam = 0.12,
    HammerHold = 0.4,
    HammerRise = 0.8,
    ChainSwing = 1.5,
    ChainPeriod = 3.6,
    ObsidianCycle = 5,
    ObsidianWarm = 0.9,
    ObsidianDamage = 15,
    ObsidianTick = 0.5,
    PistonCycle = 3.4,
    PistonShake = 0.5,
    PistonOut = 0.2,
    PistonHold = 0.6,
    PistonBack = 0.7,
    PistonReach = 6.5,
    PistonKnock = 60
}

return t1
