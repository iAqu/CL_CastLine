-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    MaxBatch = 25,
    SkipProduct = "Skip Craft Time",
    SkipMinLeft = 30,
    Categories = { "Potions", "Keys", "Chests" },
    Recipes = {
        {
            Id = "LuckPotion",
            Category = "Potions",
            Time = 300,
            Output = {
                Type = "Potion",
                Name = "Luck Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "Luck Shard",
                    Amount = 10
                }
            }
        },
        {
            Id = "CoinsPotion",
            Category = "Potions",
            Time = 300,
            Output = {
                Type = "Potion",
                Name = "Coins Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "Coins Shard",
                    Amount = 10
                }
            }
        },
        {
            Id = "XPPotion",
            Category = "Potions",
            Time = 300,
            Output = {
                Type = "Potion",
                Name = "XP Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "XP Shard",
                    Amount = 10
                }
            }
        },
        {
            Id = "MutationPotion",
            Category = "Potions",
            Time = 300,
            Output = {
                Type = "Potion",
                Name = "Mutation Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "Mutation Shard",
                    Amount = 10
                }
            }
        },
        {
            Id = "CapacityPotion",
            Category = "Potions",
            Time = 300,
            Output = {
                Type = "Potion",
                Name = "Capacity Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "Capacity Shard",
                    Amount = 10
                }
            }
        },
        {
            Id = "UltraLuckPotion",
            Category = "Potions",
            Time = 600,
            Output = {
                Type = "Potion",
                Name = "Ultra Luck Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "Luck Shard",
                    Amount = 25
                }
            }
        },
        {
            Id = "UltraCoinsPotion",
            Category = "Potions",
            Time = 600,
            Output = {
                Type = "Potion",
                Name = "Ultra Coins Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "Coins Shard",
                    Amount = 25
                }
            }
        },
        {
            Id = "UltraXPPotion",
            Category = "Potions",
            Time = 600,
            Output = {
                Type = "Potion",
                Name = "Ultra XP Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "XP Shard",
                    Amount = 25
                }
            }
        },
        {
            Id = "UltraMutationPotion",
            Category = "Potions",
            Time = 600,
            Output = {
                Type = "Potion",
                Name = "Ultra Mutation Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "Mutation Shard",
                    Amount = 25
                }
            }
        },
        {
            Id = "UltraCapacityPotion",
            Category = "Potions",
            Time = 600,
            Output = {
                Type = "Potion",
                Name = "Ultra Capacity Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "Capacity Shard",
                    Amount = 25
                }
            }
        },
        {
            Id = "RestoreStreakPotion",
            Category = "Potions",
            Time = 300,
            Output = {
                Type = "Potion",
                Name = "Restore Streak Potion"
            },
            Inputs = {
                {
                    Type = "Shard",
                    Item = "Luck Shard",
                    Amount = 2
                },
                {
                    Type = "Shard",
                    Item = "Coins Shard",
                    Amount = 2
                },
                {
                    Type = "Shard",
                    Item = "XP Shard",
                    Amount = 2
                },
                {
                    Type = "Shard",
                    Item = "Mutation Shard",
                    Amount = 2
                },
                {
                    Type = "Shard",
                    Item = "Capacity Shard",
                    Amount = 2
                }
            }
        },
        {
            Id = "SandKey",
            Category = "Keys",
            Time = 900,
            Output = {
                Type = "Key",
                Name = "Sand Key"
            },
            Inputs = {
                {
                    Type = "Key",
                    Item = "Sand Fragment",
                    Amount = 10
                }
            }
        },
        {
            Id = "FrozenKey",
            Category = "Keys",
            Time = 900,
            Output = {
                Type = "Key",
                Name = "Frozen Key"
            },
            Inputs = {
                {
                    Type = "Key",
                    Item = "Frozen Fragment",
                    Amount = 10
                }
            }
        },
        {
            Id = "LavaKey",
            Category = "Keys",
            Time = 900,
            Output = {
                Type = "Key",
                Name = "Lava Key"
            },
            Inputs = {
                {
                    Type = "Key",
                    Item = "Lava Fragment",
                    Amount = 10
                }
            }
        },
        {
            Id = "JungleKey",
            Category = "Keys",
            Time = 900,
            Output = {
                Type = "Key",
                Name = "Jungle Key"
            },
            Inputs = {
                {
                    Type = "Key",
                    Item = "Jungle Fragment",
                    Amount = 10
                }
            }
        },
        {
            Id = "FishTrap",
            Category = "Chests",
            Time = 180,
            Output = {
                Type = "Cage",
                Name = "Fish Trap"
            },
            Inputs = {
                {
                    Fish = "Common",
                    Amount = 8
                },
                {
                    Fish = "Uncommon",
                    Amount = 4
                }
            }
        },
        {
            Id = "MythicalChest",
            Category = "Chests",
            Time = 600,
            Output = {
                Type = "Chest",
                Name = "Mythical Lucky Chest"
            },
            Inputs = {
                {
                    Fish = "Legendary",
                    Amount = 3
                },
                {
                    Fish = "Mythic",
                    Amount = 1
                }
            }
        },
        {
            Id = "GodlyChest",
            Category = "Chests",
            Time = 1200,
            Output = {
                Type = "Chest",
                Name = "Godly Lucky Chest"
            },
            Inputs = {
                {
                    Fish = "Mythic",
                    Amount = 2
                },
                {
                    Fish = "Secret",
                    Amount = 1
                }
            }
        }
    }
}
local t2 = {}

for _, v1 in ipairs(t1.Recipes) do
    t2[v1.Id] = v1
end

function t1.Get(p1) -- line: 131
    -- upvalues: t2 (copy)
    return if type(p1) == "string" then t2[p1] else nil
end

function t1.Jobs(p2) -- line: 140
    -- upvalues: t2 (copy)
    local t3 = {}

    if type(p2) == "table" then
        if type(p2.CraftJobs) == "table" then
            for v2, v3 in pairs(p2.CraftJobs) do
                if type(v3) == "table" and t2[v2] then
                    t3[v2] = v3
                end
            end
        end

        local CraftJob = p2.CraftJob

        if type(CraftJob) == "table" and type(CraftJob.Id) == "string" and t2[CraftJob.Id] and not t3[CraftJob.Id] then
            t3[CraftJob.Id] = CraftJob
        end
    end

    return t3
end

function t1.JobOf(p3, p4) -- line: 159
    -- upvalues: t1 (copy)
    return if type(p4) == "string" then t1.Jobs(p3)[p4] else nil
end

function t1.Duration(p5, p6) -- line: 163
    return (tonumber(p5.Time) or 0) * p6
end

function t1.IsUnique(p7) -- line: 168
    return p7.Output.Type == "Key"
end

return t1
