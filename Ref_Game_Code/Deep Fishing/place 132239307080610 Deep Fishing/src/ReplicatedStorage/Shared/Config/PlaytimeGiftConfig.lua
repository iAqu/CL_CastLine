-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    SkyOffset = 40,
    Stages = {
        {
            Duration = 300,
            Product = "Skip Gift [1]",
            Scale = 1,
            Rewards = {
                {
                    Type = "Currency",
                    Casts = 18
                }
            }
        },
        {
            Duration = 600,
            Product = "Skip Gift [2]",
            Scale = 1.15,
            Rewards = {
                {
                    Type = "Bait",
                    Name = "Bumble Bait",
                    Amount = 6
                }
            }
        },
        {
            Duration = 1500,
            Product = "Skip Gift [3]",
            Scale = 1.3,
            Rewards = {
                {
                    Type = "Potion",
                    Name = "Luck"
                },
                {
                    Type = "Currency",
                    Casts = 70
                }
            }
        }
    },
    Format = require(script.Parent.StarterPackConfig).Format
}
