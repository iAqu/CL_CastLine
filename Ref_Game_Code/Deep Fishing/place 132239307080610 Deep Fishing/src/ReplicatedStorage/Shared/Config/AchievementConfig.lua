-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    PLACEHOLDER_IMAGE = "rbxasset://textures/ui/GuiImagePlaceholder.png",
    COIN_ICON = "rbxassetid://138186839732653",
    MAX_REWARDS = 3
}

local function coins(p1) -- line: 7
    return {
        Type = "Currency",
        Name = "Coins",
        Amount = p1
    }
end

local function bait(p2, p3) -- line: 11
    return {
        Type = "Bait",
        Name = p2,
        Amount = p3
    }
end

local function scroll(p4, p5) -- line: 15
    return {
        Type = "Scroll",
        Name = p4,
        Amount = p5
    }
end

local function chest(p6, p7) -- line: 19
    return {
        Type = "Chest",
        Name = p6,
        Amount = p7
    }
end

local function skin(p8) -- line: 23
    return {
        Type = "Skin",
        Amount = 1,
        Name = p8
    }
end

local function egg(p9, p10) -- line: 27
    return {
        Type = "Egg",
        Name = p9,
        Amount = p10
    }
end

local function tier(p11, p12, p13, p14) -- line: 31
    return {
        Goal = p11,
        Name = p12,
        Rewards = p13,
        Key = p14
    }
end

t1.Order = {
    {
        Key = "Angler",
        DisplayName = "Angler",
        Icon = "rbxassetid://77105947658776",
        Source = "FishCaught",
        Mode = "Count",
        Task = "Catch %s Fish",
        Color = Color3.fromRGB(95, 209, 240),
        ShadowColor = Color3.fromRGB(57, 174, 174),
        Tiers = {
            {
                Goal = 50,
                Name = "First Bite",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4000
                    },
                    {
                        Type = "Bait",
                        Name = "Classic Bait",
                        Amount = 3
                    }
                }
            },
            {
                Goal = 300,
                Name = "Hooked",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 3
                    }
                }
            },
            {
                Goal = 2500,
                Name = "Fisher",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6E+06
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 10000,
                Name = "Pro Angler",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 40000,
                Name = "Master Angler",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1E+10
                    },
                    {
                        Type = "Bait",
                        Name = "Prism Bait",
                        Amount = 2
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 1E+05,
                Name = "Legend of the Deep",
                Key = nil,
                Rewards = {
                    {
                        Type = "Skin",
                        Name = "Shark Rod",
                        Amount = 1
                    },
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+11
                    },
                    {
                        Type = "Bait",
                        Name = "Galaxy Bait",
                        Amount = 1
                    }
                }
            }
        }
    },
    {
        Key = "LongShot",
        DisplayName = "Long Shot",
        Icon = "rbxassetid://81020500869374",
        Source = "LongestThrow",
        Mode = "Best",
        Task = "Throw %s Studs",
        Color = Color3.fromRGB(255, 120, 95),
        ShadowColor = Color3.fromRGB(205, 60, 50),
        Tiers = {
            {
                Goal = 500,
                Name = "Lob",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 25000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 1500,
                Name = "Launch",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 3500,
                Name = "Airborne",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1500000
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 11000,
                Name = "Stratosphere",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Void Bait",
                        Amount = 2
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 15000,
                Name = "Orbit",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 7.5E+09
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    },
                    {
                        Type = "Bait",
                        Name = "Abyss Bait",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 30000,
                Name = "Beyond",
                Key = nil,
                Rewards = {
                    {
                        Type = "Skin",
                        Name = "Mariner Rod",
                        Amount = 1
                    },
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2E+11
                    },
                    {
                        Type = "Chest",
                        Name = "Secret Lucky Chest",
                        Amount = 3
                    }
                }
            }
        }
    },
    {
        Key = "Discovery",
        DisplayName = "Discovery",
        Icon = "rbxassetid://103616324348183",
        Source = "Rarities",
        Mode = "Rarity",
        Task = "Catch %s %s Fish",
        Color = Color3.fromRGB(255, 205, 70),
        ShadowColor = Color3.fromRGB(205, 150, 30),
        Tiers = {
            {
                Goal = 50,
                Name = "Lucky Break",
                Key = "Rare",
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 30000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 3
                    }
                }
            },
            {
                Goal = 500,
                Name = "Fortunate",
                Key = "Epic",
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2E+06
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 1000,
                Name = "Blessed",
                Key = "Legendary",
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 7.5E+07
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 2
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 250,
                Name = "Fabled",
                Key = "Mythic",
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Prism Bait",
                        Amount = 2
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 10,
                Name = "Whispered",
                Key = "Secret",
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+10
                    },
                    {
                        Type = "Chest",
                        Name = "Mythical Lucky Chest",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 5,
                Name = "Impossible",
                Key = "Exotic",
                Rewards = {
                    {
                        Type = "Skin",
                        Name = "Skyward Rod",
                        Amount = 1
                    },
                    {
                        Type = "Chest",
                        Name = "Secret Lucky Chest",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Mutation Scroll",
                        Amount = 1
                    }
                }
            }
        }
    },
    {
        Key = "MutationManiac",
        DisplayName = "Mutation Maniac",
        Icon = "rbxassetid://88027858295298",
        Source = "Mutations",
        Mode = "Total",
        Task = "Catch %s Mutated Fish",
        Color = Color3.fromRGB(215, 110, 255),
        ShadowColor = Color3.fromRGB(150, 55, 205),
        Tiers = {
            {
                Goal = 5,
                Name = "Oddity",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 50,
                Name = "Mutant",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+05
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 250,
                Name = "Geneticist",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 1000,
                Name = "Mad Scientist",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 3E+08
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 5000,
                Name = "Evolution",
                Key = nil,
                Rewards = {
                    {
                        Type = "Skin",
                        Name = "Verdant Rod",
                        Amount = 1
                    },
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 5E+10
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Mutation Scroll",
                        Amount = 1
                    }
                }
            }
        }
    },
    {
        Key = "HotStreak",
        DisplayName = "Hot Streak",
        Icon = "rbxassetid://76314663016824",
        Source = "BestStreak",
        Mode = "Best",
        Task = "Reach a %s Catch Streak",
        Color = Color3.fromRGB(255, 150, 40),
        ShadowColor = Color3.fromRGB(210, 90, 20),
        Tiers = {
            {
                Goal = 100,
                Name = "Warming Up",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 10000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 500,
                Name = "Heating Up",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 3E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 1000,
                Name = "Blazing",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 5E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 2500,
                Name = "Inferno",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6E+07
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 5000,
                Name = "Wildfire",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2E+08
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 10000,
                Name = "Eternal Flame",
                Key = nil,
                Rewards = {
                    {
                        Type = "Skin",
                        Name = "Siren Rod",
                        Amount = 1
                    },
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+08
                    },
                    {
                        Type = "Chest",
                        Name = "Secret Lucky Chest",
                        Amount = 3
                    }
                }
            }
        }
    },
    {
        Key = "Ricochet",
        DisplayName = "Ricochet",
        Icon = "rbxassetid://94180574483060",
        Source = "Bounces",
        Mode = "Count",
        Task = "Bounce %s Times",
        Color = Color3.fromRGB(90, 150, 255),
        ShadowColor = Color3.fromRGB(45, 90, 210),
        Tiers = {
            {
                Goal = 100,
                Name = "Skipper",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 10000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 500,
                Name = "Pinball",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 1500,
                Name = "Trick Shot",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 5000,
                Name = "Rebound Artist",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 10000,
                Name = "Chain Reaction",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1E+10
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 20000,
                Name = "Unstoppable",
                Key = nil,
                Rewards = {
                    {
                        Type = "Skin",
                        Name = "Sapphire Rod",
                        Amount = 1
                    },
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2E+11
                    },
                    {
                        Type = "Chest",
                        Name = "Secret Lucky Chest",
                        Amount = 3
                    }
                }
            }
        }
    },
    {
        Key = "HeavyLifter",
        DisplayName = "Heavy Lifter",
        Icon = "rbxassetid://112591378316892",
        Source = "KgCaught",
        Mode = "Count",
        Task = "Catch %s Kg of Fish",
        Color = Color3.fromRGB(205, 145, 85),
        ShadowColor = Color3.fromRGB(150, 95, 45),
        Tiers = {
            {
                Goal = 100,
                Name = "Full Bucket",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 8000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 5000,
                Name = "Elephant Haul",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 3E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 5E+05,
                Name = "Truckload",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 5E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 1E+07,
                Name = "Cargo Ship",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 5E+07,
                Name = "Mountain Mover",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+09
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 1E+08,
                Name = "Atlas",
                Key = nil,
                Rewards = {
                    {
                        Type = "Skin",
                        Name = "Maelstrom Rod",
                        Amount = 1
                    },
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1E+10
                    },
                    {
                        Type = "Chest",
                        Name = "Secret Lucky Chest",
                        Amount = 3
                    }
                }
            }
        }
    },
    {
        Key = "NightOwl",
        DisplayName = "Night Owl",
        Icon = "rbxassetid://138294060851976",
        Source = "NightCatches",
        Mode = "Count",
        Task = "Catch %s Fish at Night",
        Color = Color3.fromRGB(125, 125, 255),
        ShadowColor = Color3.fromRGB(70, 60, 190),
        Tiers = {
            {
                Goal = 25,
                Name = "Moonlit",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 10000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 250,
                Name = "Stargazer",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 3E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 1000,
                Name = "Night Owl",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 5E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 5000,
                Name = "Midnight Angler",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 15000,
                Name = "Lunar Legend",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1E+10
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 30000,
                Name = "Eternal Night",
                Key = nil,
                Rewards = {
                    {
                        Type = "Skin",
                        Name = "Twilight Rod",
                        Amount = 1
                    },
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2E+11
                    },
                    {
                        Type = "Chest",
                        Name = "Secret Lucky Chest",
                        Amount = 3
                    }
                }
            }
        }
    },
    {
        Key = "DockWorker",
        DisplayName = "Dock Worker",
        Source = "TaskBoardsCompleted",
        Mode = "Count",
        Task = "Send %s Task Boards",
        Icon = t1.PLACEHOLDER_IMAGE,
        Color = Color3.fromRGB(190, 140, 90),
        ShadowColor = Color3.fromRGB(130, 85, 45),
        Tiers = {
            {
                Goal = 1,
                Name = "Deckhand",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 10000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 5,
                Name = "Loader",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 20,
                Name = "Stevedore",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 50,
                Name = "Harbor Master",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 100,
                Name = "Shipping Tycoon",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1E+10
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    },
                    {
                        Type = "Chest",
                        Name = "Secret Lucky Chest",
                        Amount = 3
                    }
                }
            }
        }
    },
    {
        Key = "Trailblazer",
        DisplayName = "Trailblazer",
        Source = "TrailRolls",
        Mode = "Count",
        Task = "Roll %s Rod Trails",
        Icon = t1.PLACEHOLDER_IMAGE,
        Color = Color3.fromRGB(120, 220, 255),
        ShadowColor = Color3.fromRGB(50, 140, 210),
        Tiers = {
            {
                Goal = 5,
                Name = "First Spark",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 10000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 25,
                Name = "Trail Seeker",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 100,
                Name = "Light Chaser",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 400,
                Name = "Comet Chaser",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 1000,
                Name = "Nebula Hunter",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1E+10
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    },
                    {
                        Type = "Chest",
                        Name = "Secret Lucky Chest",
                        Amount = 3
                    }
                }
            }
        }
    },
    {
        Key = "Hatcher",
        DisplayName = "Hatcher",
        Source = "EggsHatched",
        Mode = "Count",
        Task = "Hatch %s Eggs",
        Icon = t1.PLACEHOLDER_IMAGE,
        Color = Color3.fromRGB(255, 215, 120),
        ShadowColor = Color3.fromRGB(215, 150, 50),
        Tiers = {
            {
                Goal = 3,
                Name = "Egg Sitter",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 10000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 15,
                Name = "Hatchling",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 50,
                Name = "Breeder",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 150,
                Name = "Nest Keeper",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 400,
                Name = "Egg Legend",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1E+10
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    },
                    {
                        Type = "Egg",
                        Name = "Jungle Egg",
                        Amount = 1
                    }
                }
            }
        }
    },
    {
        Key = "StarMaker",
        DisplayName = "Star Maker",
        Source = "StarMerges",
        Mode = "Count",
        Task = "Merge Pets %s Times",
        Icon = t1.PLACEHOLDER_IMAGE,
        Color = Color3.fromRGB(255, 230, 90),
        ShadowColor = Color3.fromRGB(215, 165, 30),
        Tiers = {
            {
                Goal = 1,
                Name = "First Star",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 10000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 5,
                Name = "Twin Stars",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 15,
                Name = "Constellation",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 40,
                Name = "Star Forge",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 100,
                Name = "Supernova",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1E+10
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    },
                    {
                        Type = "Chest",
                        Name = "Secret Lucky Chest",
                        Amount = 3
                    }
                }
            }
        }
    },
    {
        Key = "SpiritCaller",
        DisplayName = "Spirit Caller",
        Source = "AbilityCasts",
        Mode = "Count",
        Task = "Land %s Ability Casts",
        Icon = t1.PLACEHOLDER_IMAGE,
        Color = Color3.fromRGB(90, 230, 210),
        ShadowColor = Color3.fromRGB(35, 160, 150),
        Tiers = {
            {
                Goal = 10,
                Name = "Awakened",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 10000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 100,
                Name = "Channeler",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 500,
                Name = "Medium",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 2500,
                Name = "Tide Shaman",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 10000,
                Name = "Celestial One",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1E+10
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    },
                    {
                        Type = "Scroll",
                        Name = "Spirit Orb",
                        Amount = 10
                    }
                }
            }
        }
    },
    {
        Key = "CrewMate",
        DisplayName = "Crew Mate",
        Source = "PartyCatches",
        Mode = "Count",
        Task = "Catch %s Fish in a Party",
        Icon = t1.PLACEHOLDER_IMAGE,
        Color = Color3.fromRGB(255, 130, 170),
        ShadowColor = Color3.fromRGB(205, 70, 115),
        Tiers = {
            {
                Goal = 100,
                Name = "Deckmate",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 10000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 1000,
                Name = "Shipmate",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 4E+05
                    },
                    {
                        Type = "Bait",
                        Name = "Frost Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 10000,
                Name = "Bosun",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 6E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 40000,
                Name = "First Mate",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Voltage Bait",
                        Amount = 3
                    },
                    {
                        Type = "Scroll",
                        Name = "Mutation Scroll",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 1E+05,
                Name = "Fleet Legend",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 1E+10
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    },
                    {
                        Type = "Chest",
                        Name = "Secret Lucky Chest",
                        Amount = 3
                    }
                }
            }
        }
    },
    {
        Key = "Perfectionist",
        DisplayName = "Perfectionist",
        Icon = "rbxassetid://132224190205095",
        Source = "PerfectCasts",
        Mode = "Count",
        Task = "Land %s Perfect Casts",
        Color = Color3.fromRGB(120, 235, 95),
        ShadowColor = Color3.fromRGB(60, 170, 50),
        Tiers = {
            {
                Goal = 10,
                Name = "Clean Release",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 10000
                    },
                    {
                        Type = "Bait",
                        Name = "Tide Bait",
                        Amount = 2
                    }
                }
            },
            {
                Goal = 50,
                Name = "Precise",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 3E+06
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 200,
                Name = "Sharpshooter",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+08
                    },
                    {
                        Type = "Bait",
                        Name = "Venom Bait",
                        Amount = 2
                    },
                    {
                        Type = "Scroll",
                        Name = "Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 600,
                Name = "Flawless",
                Key = nil,
                Rewards = {
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2E+10
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    }
                }
            },
            {
                Goal = 1500,
                Name = "Perfection",
                Key = nil,
                Rewards = {
                    {
                        Type = "Skin",
                        Name = "Arcane Rod",
                        Amount = 1
                    },
                    {
                        Type = "Currency",
                        Name = "Coins",
                        Amount = 2.5E+11
                    },
                    {
                        Type = "Scroll",
                        Name = "Ultra Enchant Stone",
                        Amount = 1
                    }
                }
            }
        }
    }
}
require(script.Parent.BalancePass).Apply("Achievements", t1.Order)
t1.Items = {}

for v1, v2 in ipairs(t1.Order) do
    v2.LayoutOrder = v1

    for v3, v4 in ipairs(v2.Tiers) do
        if #v4.Rewards > t1.MAX_REWARDS then
            warn(string.format("achievement_too_many_rewards: %s #%d has %d", v2.Key, v3, #v4.Rewards))
        end
    end

    t1.Items[v2.Key] = v2
end

function t1.Get(p15) -- line: 314
    -- upvalues: t1 (copy)
    return if type(p15) == "string" then t1.Items[p15] else nil
end

function t1.State(p16) -- line: 321
    local v5 = p16 and p16.Achievements

    if type(v5) ~= "table" then
        return {}, {}
    end

    return type(v5.Claimed) == "table" and v5.Claimed or {}, type(v5.Counters) == "table" and v5.Counters or {}
end

function t1.Claimed(p17, p18) -- line: 329
    -- upvalues: t1 (copy)
    return (math.clamp(math.floor(tonumber(t1.State(p18)[p17.Key]) or 0), 0, #p17.Tiers))
end

function t1.Active(p19, p20) -- line: 334
    -- upvalues: t1 (copy)
    local v10 = t1.Claimed(p19, p20) + 1

    return v10, p19.Tiers[v10]
end

function t1.Progress(p21, p22) -- line: 339
    -- upvalues: t1 (copy)
    local _, v11 = t1.State(p22)

    return tonumber(v11[p21.Key]) or 0
end

function t1.Contribution(p23, p24, p25) -- line: 344
    local v13 = p25[p23.Source]

    if p23.Mode == "Count" then
        return tonumber(v13) or 0
    end

    if type(v13) ~= "table" then
        return 0
    end

    if p23.Mode == "Rarity" then
        return tonumber(v13[p24.Key]) or 0
    end

    if p23.Mode ~= "Total" then
        return 0
    end

    local n1 = 0

    for _, v15 in pairs(v13) do
        n1 += tonumber(v15) or 0
    end

    return n1
end

function t1.CanClaim(p26, p27) -- line: 365
    -- upvalues: t1 (copy)
    local _, v16 = t1.Active(p26, p27)

    return v16 ~= nil and t1.Progress(p26, p27) >= v16.Goal
end

function t1.ClaimableCount(p28) -- line: 370
    -- upvalues: t1 (copy)
    local n2 = 0

    for _, v17 in ipairs(t1.Order) do
        if t1.CanClaim(v17, p28) then
            n2 += 1
        end
    end

    return n2
end

function t1.IsComplete(p29, p30) -- line: 380
    -- upvalues: t1 (copy)
    return t1.Claimed(p29, p30) >= #p29.Tiers
end

function t1.AllComplete(p31) -- line: 384
    -- upvalues: t1 (copy)
    for _, v18 in ipairs(t1.Order) do
        if not t1.IsComplete(v18, p31) then
            return false
        end
    end

    return true
end

return t1
