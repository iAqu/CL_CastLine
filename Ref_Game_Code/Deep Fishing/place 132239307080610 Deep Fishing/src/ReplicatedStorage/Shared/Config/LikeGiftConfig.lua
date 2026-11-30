-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Rewards = {
        {
            Kind = "Coins",
            Weight = 42.2,
            Casts = { 0.8, 1.8 }
        },
        {
            Kind = "XP",
            Weight = 22,
            LevelFraction = { 0.01, 0.02 }
        },
        {
            Kind = "Bait",
            Weight = 15,
            TierOffset = -0.15,
            Amount = { 1, 2 }
        },
        {
            Kind = "Coins",
            Weight = 12,
            Casts = { 4, 8 }
        },
        {
            Kind = "Potion",
            Weight = 6,
            Name = "Luck"
        },
        {
            Kind = "Chest",
            Weight = 1.5,
            Name = "Mythical Lucky Chest"
        },
        {
            Kind = "Scroll",
            Weight = 1.2,
            Name = "Mutation Scroll"
        },
        {
            Kind = "Skin",
            Weight = 0.1,
            Name = "Amethyst Rod"
        }
    },
    ItemName = "Like Gift",
    CashFloor = 25,
    RodLadderLength = 20
}
