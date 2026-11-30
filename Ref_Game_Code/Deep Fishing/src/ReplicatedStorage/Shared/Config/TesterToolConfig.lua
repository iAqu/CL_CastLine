-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Keybind = Enum.KeyCode.F4,
    CleanScreenKey = Enum.KeyCode.H,
    HoldSeconds = 1.4,
    HistorySize = 12,
    MaxPins = 10,
    PrefsStore = "TesterToolPrefs_v1",
    PrefsSaveDelay = 6,
    DefaultPins = { "Coins", "ForceFish", "Weather", "CleanScreen", "Cutscene" },
    Limits = {
        Coins = 1E+12,
        XP = 1E+08,
        Bait = 100,
        Fish = 10,
        Item = 25,
        Pet = 10,
        Egg = 25,
        ForceFish = 10,
        StageFind = 10,
        Bounce = 10,
        Level = 1000,
        Minutes = 30
    },
    Accents = {
        Green = {
            Color3.fromRGB(109, 255, 93),
            Color3.fromRGB(0, 198, 0)
        },
        Blue = {
            Color3.fromRGB(97, 247, 255),
            Color3.fromRGB(0, 136, 255)
        },
        Red = {
            Color3.fromRGB(255, 147, 149),
            Color3.fromRGB(255, 0, 4)
        },
        Purple = {
            Color3.fromRGB(255, 108, 243),
            Color3.fromRGB(183, 0, 255)
        },
        Gold = {
            Color3.fromRGB(255, 228, 92),
            Color3.fromRGB(255, 166, 0)
        },
        Yellow = {
            Color3.fromRGB(255, 238, 111),
            Color3.fromRGB(255, 149, 0)
        },
        Teal = {
            Color3.fromRGB(125, 255, 224),
            Color3.fromRGB(0, 168, 143)
        },
        Pink = {
            Color3.fromRGB(255, 166, 220),
            Color3.fromRGB(255, 61, 154)
        },
        Orange = {
            Color3.fromRGB(255, 192, 107),
            Color3.fromRGB(255, 106, 0)
        }
    },
    Presets = {
        {
            Name = "Fresh",
            Label = "Fresh start",
            Hint = "Wipes your save and rejoins you as a new player. Hold.",
            Accent = "Red",
            Reset = true
        },
        {
            Name = "Dunehaven",
            Label = "Dunehaven ready",
            Hint = "The level and coins for the Dunehaven gate.",
            Accent = "Green",
            LevelOf = "World 2",
            CoinsOf = "World 2"
        },
        {
            Name = "Frostmere",
            Label = "Frostmere ready",
            Hint = "The level and coins for the Frostmere gate, upgrades maxed.",
            Accent = "Blue",
            LevelOf = "World 3",
            CoinsOf = "World 3",
            MaxUpgrades = true
        },
        {
            Name = "Endgame",
            Label = "Endgame",
            Hint = "Emberdeep's level, 1T coins, upgrades maxed, the best rod.",
            Accent = "Gold",
            LevelOf = "World 4",
            Coins = 1E+12,
            MaxUpgrades = true,
            BestRod = true
        },
        {
            Name = "VerdantCrown",
            Label = "Verdant Crown ready",
            Hint = "The level and coins for the Verdant Crown gate.",
            Accent = "Teal",
            LevelOf = "World 5",
            CoinsOf = "World 5"
        }
    },
    Freecam = {
        Speed = 4,
        MinSpeed = 1,
        MaxSpeed = 10,
        StudsPerSecond = 14,
        SlowFactor = 0.25,
        Fov = 70,
        MinFov = 20,
        MaxFov = 110,
        LookDegreesPerPixel = 0.25,
        ZoomStep = 5,
        Smoothing = 10
    }
}

local function give(p1) -- line: 69
    return {
        Kind = "Button",
        Mode = "Give",
        Label = "Give",
        Primary = true,
        Accent = p1
    }
end

local function minutes() -- line: 73
    return {
        Kind = "Amount",
        Key = "Minutes",
        Default = "15",
        Chips = { "5", "15", "30" }
    }
end

local function startStop() -- line: 77
    return {
        Kind = "Button",
        Mode = "Start",
        Label = "Start",
        Primary = true
    }, {
        Kind = "Button",
        Mode = "Stop",
        Label = "Stop",
        Accent = "Red"
    }
end

t1.Tabs = {
    {
        Name = "Quick",
        Accent = "Gold",
        Hint = "Your pinned tools, presets and recent actions",
        Tools = {
            {
                Id = "Preset",
                Title = "Jump to a stage",
                Hint = "One click sets you up for a stage. Worlds stay locked: you buy the gate.",
                Keywords = "preset scenario fresh endgame dunehaven frostmere",
                Custom = "Presets",
                Wide = true,
                New = true,
                NoPin = true
            }
        }
    },
    {
        Name = "Me",
        Accent = "Green",
        Hint = "Your coins, level, passes and save",
        Tools = {
            {
                Id = "Coins",
                Title = "Coins",
                Hint = "Adds coins to you, up to {Coins}",
                Keywords = "money cash",
                Controls = {
                    {
                        Kind = "Amount",
                        Key = "Amount",
                        Default = "1M",
                        Chips = { "1K", "1M", "1B", "1T" }
                    },
                    {
                        Kind = "Button",
                        Mode = "Give",
                        Label = "Give",
                        Accent = nil,
                        Primary = true
                    }
                }
            },
            {
                Id = "XP",
                Title = "XP",
                Hint = "Adds XP to you, up to {XP}",
                Keywords = "level experience",
                Controls = {
                    {
                        Kind = "Amount",
                        Key = "Amount",
                        Default = "50K",
                        Chips = { "10K", "100K", "1M", "10M" }
                    },
                    {
                        Kind = "Button",
                        Mode = "Give",
                        Label = "Give",
                        Accent = nil,
                        Primary = true
                    }
                }
            },
            {
                Id = "Pass",
                Title = "Gamepasses",
                Hint = "Switch a pass on or off for your account. The switches show what you own.",
                Keywords = "gamepass vip lucky magnet auto sell",
                Custom = "Passes",
                Wide = true,
                NoPin = true
            },
            {
                Id = "TradingHub",
                Title = "Trading Hub",
                Hint = "Teleports you to the Trading place. Its Back to fishing button brings you home.",
                Keywords = "trade trading teleport hub",
                New = true,
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "Go",
                        Label = "Teleport",
                        Primary = true
                    }
                }
            },
            {
                Id = "TutorialReplay",
                Title = "Replay tutorial",
                Hint = "Rejoins you as a brand-new player on a throwaway save. Nothing there is kept; your next rejoin brings your real save back.",
                Keywords = "tutorial onboarding first join new player fresh guide",
                New = true,
                Wide = true,
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "Replay",
                        Label = "Hold to replay",
                        Accent = "Purple",
                        Hold = true,
                        Primary = true
                    }
                }
            },
            {
                Id = "ResetData",
                Title = "Reset my data",
                Hint = "Wipes your Dev save and kicks you. Hold the button to confirm.",
                Keywords = "wipe fresh new player",
                Wide = true,
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "Reset",
                        Label = "Hold to wipe",
                        Accent = "Red",
                        Hold = true,
                        Primary = true
                    }
                }
            }
        }
    },
    {
        Name = "Items",
        Accent = "Blue",
        Hint = "Give yourself anything in the catalogue",
        Tools = {
            {
                Id = "Rod",
                Title = "Rod",
                Hint = "Unlocks it; equips it if it beats yours",
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Rod",
                        List = "Rod",
                        Grow = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Give",
                        Label = "Give",
                        Accent = nil,
                        Primary = true
                    }
                }
            },
            {
                Id = "Skin",
                Title = "Rod skin",
                Hint = "Unlocks the skin for you",
                Keywords = "cosmetic",
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Skin",
                        List = "Skin",
                        Grow = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Give",
                        Label = "Give",
                        Accent = nil,
                        Primary = true
                    }
                }
            },
            {
                Id = "Fish",
                Title = "Fish",
                Hint = "Straight into your backpack, up to {Fish} at a time. Type a Kg for a set weight (kept inside what that fish can grow to).",
                Keywords = "weight kg size",
                Wide = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Mutation",
                        List = "Mutation",
                        Label = "Mutation"
                    },
                    {
                        Kind = "Picker",
                        Key = "Fish",
                        List = "Fish",
                        Label = "Fish",
                        Grow = true
                    },
                    {
                        Kind = "Amount",
                        Key = "Kg",
                        Label = "Kg",
                        Default = "",
                        Placeholder = "Normal"
                    },
                    {
                        Kind = "Amount",
                        Key = "Amount",
                        Label = "Amount",
                        Default = "1",
                        Chips = { "1", "5", "10" }
                    },
                    {
                        Kind = "Button",
                        Mode = "Give",
                        Label = "Give",
                        Accent = nil,
                        Primary = true
                    }
                }
            },
            {
                Id = "Item",
                Title = "Item",
                Hint = "Potions, throw charges, keys, chests, cages, scrolls, food and more, up to {Item}",
                Keywords = "potion charge key chest cage scroll food crown summon",
                Wide = true,
                New = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Item",
                        List = "Item",
                        Label = "Item",
                        Grow = true
                    },
                    {
                        Kind = "Amount",
                        Key = "Amount",
                        Label = "Amount",
                        Default = "1",
                        Chips = { "1", "5", "25" }
                    },
                    {
                        Kind = "Button",
                        Mode = "Give",
                        Label = "Give",
                        Accent = nil,
                        Primary = true
                    }
                }
            },
            {
                Id = "Bait",
                Title = "Bait",
                Hint = "Up to {Bait} at a time",
                Wide = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Bait",
                        List = "Bait",
                        Label = "Bait",
                        Grow = true
                    },
                    {
                        Kind = "Amount",
                        Key = "Amount",
                        Label = "Amount",
                        Default = "10",
                        Chips = { "1", "10", "100" }
                    },
                    {
                        Kind = "Button",
                        Mode = "Give",
                        Label = "Give",
                        Accent = nil,
                        Primary = true
                    }
                }
            }
        }
    },
    {
        Name = "Pets",
        Accent = "Pink",
        Hint = "Pets and eggs",
        Tools = {
            {
                Id = "Pet",
                Title = "Pet",
                Hint = "Adds pets to your Pets tab, up to {Pet}",
                Keywords = "animal",
                New = true,
                Wide = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Pet",
                        List = "Pet",
                        Label = "Pet",
                        Grow = true
                    },
                    {
                        Kind = "Amount",
                        Key = "Amount",
                        Label = "Amount",
                        Default = "1",
                        Chips = { "1", "3", "10" }
                    },
                    {
                        Kind = "Button",
                        Mode = "Give",
                        Label = "Give",
                        Accent = nil,
                        Primary = true
                    }
                }
            },
            {
                Id = "Egg",
                Title = "Egg",
                Hint = "Eggs land in your bag, ready for the hatchery. Up to {Egg}",
                Keywords = "hatch",
                New = true,
                Wide = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Egg",
                        List = "Egg",
                        Label = "Egg",
                        Grow = true
                    },
                    {
                        Kind = "Amount",
                        Key = "Amount",
                        Label = "Amount",
                        Default = "1",
                        Chips = { "1", "5", "25" }
                    },
                    {
                        Kind = "Button",
                        Mode = "Give",
                        Label = "Give",
                        Accent = nil,
                        Primary = true
                    }
                }
            }
        }
    },
    {
        Name = "Fishing",
        Accent = "Purple",
        Hint = "Your next casts and your upgrades",
        Tools = {
            {
                Id = "ForceFish",
                Title = "Stage next catch",
                Hint = "Your next casts land this fish. Good for recording a catch.",
                Keywords = "force catch",
                Wide = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Mutation",
                        List = "Mutation",
                        Label = "Mutation"
                    },
                    {
                        Kind = "Picker",
                        Key = "Fish",
                        List = "Fish",
                        Label = "Fish",
                        Grow = true
                    },
                    {
                        Kind = "Amount",
                        Key = "Amount",
                        Label = "Casts",
                        Default = "1",
                        Chips = { "1", "3", "10" }
                    },
                    {
                        Kind = "Button",
                        Mode = "Stage",
                        Label = "Stage",
                        Primary = true
                    }
                }
            },
            {
                Id = "StageFind",
                Title = "Stage next find",
                Hint = "Your next cast also hooks this item",
                Keywords = "force item chest egg key",
                New = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Item",
                        List = "StageItem",
                        Grow = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Stage",
                        Label = "Stage",
                        Primary = true
                    }
                }
            },
            {
                Id = "Bounce",
                Title = "Bounces",
                Hint = "Forced bounces on your next cast, 0 to {Bounce}",
                Keywords = "skip",
                Controls = {
                    {
                        Kind = "Amount",
                        Key = "Amount",
                        Default = "5",
                        Chips = { "0", "3", "10" }
                    },
                    {
                        Kind = "Button",
                        Mode = "Set",
                        Label = "Set",
                        Primary = true
                    }
                }
            },
            {
                Id = "Upgrade",
                Title = "Upgrades",
                Hint = "Levels for the world you are in",
                Keywords = "capacity strength weight bounce level max",
                Custom = "Upgrades",
                Wide = true,
                NoPin = true
            },
            {
                Id = "Mutate",
                Title = "Mutate held fish",
                Hint = "Changes the mutation on the fish in your hand",
                Keywords = "mutation",
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Mutation",
                        List = "Mutation",
                        Grow = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Apply",
                        Label = "Apply",
                        Primary = true
                    }
                }
            },
            {
                Id = "IceAlwaysLand",
                Title = "Ice Fishing: always land",
                Hint = "Every bait you drop lands. Only you, until you rejoin.",
                Keywords = "ice fishing luck no fail never miss level admin",
                New = true,
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "On",
                        Label = "On",
                        Primary = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Off",
                        Label = "Off",
                        Accent = "Blue"
                    }
                }
            },
            {
                Id = "IceGuide",
                Title = "Ice Fishing: replay tutorial",
                Hint = "Shows the first-run tutorial next time you enter the ice. Your progress stays.",
                Keywords = "ice fishing tutorial guide onboarding new player",
                New = true,
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "On",
                        Label = "Replay",
                        Primary = true
                    }
                }
            },
            {
                Id = "SunkenToken",
                Title = "Sunken Token",
                Hint = "Start: drops on at 1 in 5 per fish, this server, Studio only. Give: award it now. Reset: clear yours.",
                Keywords = "sunken token golden ticket free shop claim",
                New = true,
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "Start",
                        Label = "Start",
                        Primary = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Give",
                        Label = "Give"
                    },
                    {
                        Kind = "Button",
                        Mode = "Reset",
                        Label = "Reset",
                        Accent = "Blue"
                    },
                    {
                        Kind = "Button",
                        Mode = "Off",
                        Label = "Off",
                        Accent = "Blue"
                    }
                }
            }
        }
    },
    {
        Name = "Server",
        Accent = "Orange",
        Hint = "Events on this server only",
        Tools = {
            {
                Id = "Weather",
                Title = "Weather",
                Hint = "Up to {Minutes} minutes, this server only",
                Keywords = "event rain thunder blizzard volcano",
                Live = "Weather",
                Wide = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Weather",
                        List = "Weather",
                        Grow = true
                    },
                    {
                        Kind = "Amount",
                        Key = "Minutes",
                        Default = "15",
                        Chips = { "5", "15", "30" }
                    },
                    startStop()
                }
            },
            {
                Id = "Luck",
                Title = "Server luck",
                Hint = "Up to the top rung players can buy",
                Keywords = "boost",
                Live = "Luck",
                Wide = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Luck",
                        List = "Luck",
                        Grow = true
                    },
                    {
                        Kind = "Amount",
                        Key = "Minutes",
                        Default = "15",
                        Chips = { "5", "15", "30" }
                    },
                    startStop()
                }
            },
            {
                Id = "Boss",
                Title = "Boss event",
                Hint = "Opens the boss window on this server",
                Keywords = "kraken leviathan sunken egg drop whale",
                Live = "Boss",
                Wide = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Boss",
                        List = "Boss",
                        Grow = true
                    },
                    {
                        Kind = "Amount",
                        Key = "Minutes",
                        Default = "15",
                        Chips = { "5", "15", "30" }
                    },
                    startStop()
                }
            },
            {
                Id = "SpawnFish",
                Title = "Event fish",
                Hint = "Everyone on this server can catch it while it runs",
                Keywords = "spawn",
                Live = "EventFish",
                Wide = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Fish",
                        List = "Fish",
                        Grow = true
                    },
                    {
                        Kind = "Amount",
                        Key = "Minutes",
                        Default = "15",
                        Chips = { "5", "15", "30" }
                    },
                    startStop()
                }
            },
            {
                Id = "Time",
                Title = "Time of day",
                Hint = "Jumps the day/night cycle on this server",
                Keywords = "day night",
                Wide = true,
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "Day",
                        Label = "Day",
                        Accent = "Yellow",
                        Primary = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Night",
                        Label = "Night",
                        Accent = "Purple"
                    },
                    {
                        Kind = "Button",
                        Mode = "Reset",
                        Label = "Back to normal",
                        Accent = "Blue"
                    }
                }
            }
        }
    },
    {
        Name = "Creator",
        Accent = "Teal",
        Hint = "Camera and scenes for recording",
        Tools = {
            {
                Id = "CleanScreen",
                Title = "Clean screen",
                Hint = "Hides the whole HUD and nametags. Press H (on a phone: tap the button at the top) to bring them back.",
                Keywords = "hide hud ui record",
                New = true,
                Toggle = "CleanScreen"
            },
            {
                Id = "Freecam",
                Title = "Free camera",
                Hint = "WASD to move, Q/E down/up, Shift for slow, right-drag to look, wheel to zoom. Phone: stick to fly, drag to look.",
                Keywords = "camera cinematic",
                New = true,
                Toggle = "Freecam",
                Controls = {
                    {
                        Kind = "Slider",
                        Key = "Speed",
                        Label = "Speed",
                        Min = 1,
                        Max = 10,
                        Default = 4
                    },
                    {
                        Kind = "Slider",
                        Key = "Fov",
                        Label = "Field of view",
                        Min = 20,
                        Max = 110,
                        Default = 70
                    }
                }
            },
            {
                Id = "Cutscene",
                Title = "Play a cutscene",
                Hint = "Plays for you only. A world's scene needs you in that world.",
                Keywords = "trailer cinematic leviathan sunken scene",
                New = true,
                Wide = true,
                Controls = {
                    {
                        Kind = "Picker",
                        Key = "Scene",
                        List = "Scene",
                        Label = "Scene",
                        Grow = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Play",
                        Label = "Play",
                        Primary = true
                    }
                }
            },
            {
                Id = "HideTags",
                Title = "Hide my tags",
                Hint = "Hides your title, streak and badge over your head for everyone. Until you rejoin.",
                Keywords = "incognito title streak badge nametag",
                New = true,
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "Hide",
                        Label = "Hide",
                        Primary = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Show",
                        Label = "Show",
                        Accent = "Blue"
                    }
                }
            },
            {
                Id = "Rename",
                Title = "Display name",
                Hint = "The name others see over your head. Until you rejoin.",
                Keywords = "rename nickname incognito nametag",
                New = true,
                Wide = true,
                Controls = {
                    {
                        Kind = "Amount",
                        Key = "Name",
                        Label = "Name",
                        Default = "",
                        Placeholder = "New name",
                        Grow = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Set",
                        Label = "Set",
                        Primary = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Reset",
                        Label = "My name",
                        Accent = "Blue"
                    }
                }
            }
        }
    },
    {
        Name = "Season",
        Accent = "Yellow",
        Hint = "The Descent season pass",
        Tools = {
            {
                Id = "SeasonTier",
                Title = "Season tier",
                Hint = "Sets your tier",
                Keywords = "pass descent",
                Controls = {
                    {
                        Kind = "Slider",
                        Key = "Tier",
                        Label = "Tier",
                        Min = 0,
                        Max = 30,
                        Default = 10
                    },
                    {
                        Kind = "Button",
                        Mode = "Set",
                        Label = "Set",
                        Primary = true
                    }
                }
            },
            {
                Id = "GoldenLine",
                Title = "Golden Line",
                Hint = "The paid season track",
                Keywords = "premium",
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "On",
                        Label = "On",
                        Accent = "Green",
                        Primary = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Off",
                        Label = "Off",
                        Accent = "Red"
                    }
                }
            },
            {
                Id = "SeasonClaims",
                Title = "Season claims",
                Hint = "Lets you claim every reward again. Hold to confirm.",
                Keywords = "reset rewards",
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "Reset",
                        Label = "Hold to reset",
                        Accent = "Red",
                        Hold = true,
                        Primary = true
                    }
                }
            },
            {
                Id = "SeasonQuests",
                Title = "Season quests",
                Hint = "Finish, reroll or gift your current quests",
                Keywords = "quest",
                Controls = {
                    {
                        Kind = "Button",
                        Mode = "Complete",
                        Label = "Complete",
                        Accent = "Green",
                        Primary = true
                    },
                    {
                        Kind = "Button",
                        Mode = "Reroll",
                        Label = "Reroll",
                        Accent = "Blue"
                    },
                    {
                        Kind = "Button",
                        Mode = "Gift",
                        Label = "Gift",
                        Accent = "Gold"
                    }
                }
            }
        }
    }
}

return t1
