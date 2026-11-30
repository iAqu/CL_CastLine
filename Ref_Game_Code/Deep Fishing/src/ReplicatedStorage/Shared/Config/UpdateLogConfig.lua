-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function rgb(p1, p2, p3) -- line: 12
    return Color3.fromRGB(p1, p2, p3)
end

local function sub(p4) -- line: 16
    return {
        Sub = p4
    }
end

t1.Pages = {
    {
        Name = "Update16",
        Title = "Update 16",
        Sections = {
            {
                Title = "Crews",
                Color = Color3.fromRGB(90, 200, 255),
                Lines = { "- Create a crew or join one with your friends and others!", "- Your crew name tag shows above your head", "- Fish together to level up your crew (25 levels)", "- Every level gives more member slots and a bigger crew bonus", "- Weekly crew goals: fill them to earn Crew Lucky Chests", "- Level 15: Crew Anchor Rod Skin", "- Level 25: the Crew Flagship boat" }
            },
            {
                Title = "Thanksgiving Event",
                Color = Color3.fromRGB(255, 150, 60),
                Lines = { "- Thanksgiving is here from Nov 22 to 29!", "- 10 new limited Thanksgiving fish", "- New Thanksgiving Island with the Harvest Chef", "- Bring the Chef all 10 Thanksgiving fish to get the Exclusive Acorn Harvest Rod Skin", "- Then cook 3 Feast Recipes for the Exclusive Autumn Maple Rod Skin" }
            },
            {
                Title = "Roasted Mutation",
                Color = Color3.fromRGB(214, 120, 60),
                Lines = { "- New Roasted mutation, live from Nov 22 to Dec 6" }
            },
            {
                Title = "Thanksgiving Rods",
                Color = Color3.fromRGB(230, 170, 90),
                Lines = { "- 2 new Limited rods in the Shop: Turkey Plume & Cornucopia", "- New Exclusive rod: Yin Yang Equinox" }
            },
            {
                Title = "Eggs",
                Color = Color3.fromRGB(150, 220, 90),
                Lines = { "- New limited time Exclusive Roast Turkey Egg", "- New free limited time Caramel Apple Egg" }
            },
            {
                Title = "Sunken Token",
                Color = Color3.fromRGB(255, 215, 0),
                Lines = { "- Fish up the golden Sunken Token (1 in a million!)", "- Use it to claim items from the Shop for free (rod skins and coins not included)", "- What you claim is yours to keep" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(200, 200, 200),
                Lines = {
                    "- New Ice Fishing stage",
                    "- 50 new pond decorations",
                    "- 6 new achievement tracks",
                    "- Back to Boat button",
                    "- Drink potions in bulk",
                    "- Try Auto Sell for free",
                    "- Bloodlit is easier to get",
                    "- Better translations in 19 languages",
                    "- Faster joins, better FPS and less lag",
                    "- Fixed world loading and teleports (bad connection, wrong world, boat teleports, rejoining after being idle)",
                    "- Auto fishing no longer gets stuck on frozen fish",
                    "- Hooked fish are no longer lost when you claim them",
                    "- Cage fish follow your Auto Sell and Auto Delete settings",
                    "- Ice Fishing no longer freezes after a missed tap",
                    "- Gifts you buy always arrive",
                    "- Fixed the Inventory Lock button, blank Enchant Stone icons, Pond Storage cards shrinking, the sky showing underwater and rod effects in the floor",
                    "- Opening a menu no longer closes NPC dialogs",
                    "- Many bug fixes"
                }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(255, 235, 59),
                Lines = {
                    {
                        Sub = "(Use codes in the Shop)"
                    },
                    "- update16",
                    "- thanksgiving",
                    "- crews"
                }
            }
        }
    },
    {
        Name = "Update15",
        Title = "Update 15",
        Sections = {
            {
                Title = "Rod Abilities",
                Color = Color3.fromRGB(90, 230, 210),
                Lines = {
                    "- Give your rod a special power at the new Spirit Shrine in World 2 (or just click the + next to the Golden Throw)",
                    "- Roll abilities with Spirit Orbs",
                    "- Your ability powers up a cast every few throws (rarer = stronger but less often)",
                    "- Splash: +5 hooks",
                    "- Ember: the rarest fish bites first",
                    "- Glacier: fish freeze in place",
                    "- Thunder: x3 mutation chance",
                    "- Giant: bigger fish",
                    "- Tsunami: +20 hooks and fish get pulled in",
                    "- Kraken: catch the whole school!",
                    "- Eclipse: a guaranteed bonus find",
                    "- Celestial: Splash, Ember, Glacier, Thunder, Giant & Eclipse all at once!"
                }
            },
            {
                Title = "Raid Boss: Riptide Sovereign",
                Color = Color3.fromRGB(80, 170, 255),
                Lines = { "- A giant whale boss rises from the sea every 2 hours!", "- Catch fish together with your server to feed it (you keep your fish)", "- Every catch fills the feeding bar, rarer fish fill it faster", "- Watch it hunt the shoal around it for bonus progress", "- Each tide triggers a Tide Surge: x2 Luck and golden pearls!", "- Fill the bar to calm it and get rewards: potions, scrolls & enchant stones", "- Reach the 3rd tide for a chance at the Exclusive Riptide Sovereign fish" }
            },
            {
                Title = "Ice Fishing",
                Color = Color3.fromRGB(79, 195, 247),
                Lines = { "- New stage: Storm", "- Miss a fish and you keep a Hurt copy of it" }
            },
            {
                Title = "Yin & Yang Rods",
                Color = Color3.fromRGB(255, 226, 150),
                Lines = { "- 2 new Exclusive rods: Yin Moonfang & Yang Sunflare" }
            },
            {
                Title = "Shop",
                Color = Color3.fromRGB(255, 196, 64),
                Lines = { "- Pity for the Dino Egg and Pharaoh Bottle: buy enough and the next one holds a guaranteed top reward", "- New shop in the Trading Hub" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(200, 200, 200),
                Lines = {
                    "- New music",
                    "- 2 new badges: First Exotic & First Divine",
                    "- Streaks last 3 minutes without a catch (was 1.5)",
                    "- Streaks pause while a menu is open",
                    "- Click or tap to skip the enchant reel",
                    "- Less memory use (worlds load in when needed)",
                    "- Fixed weather events leaking into other areas",
                    "- Fixed the Task Board cargo panel freezing while a boat is at sea",
                    "- Used bosses keep their [Used] tag in trades (Glacier Tyrant, Aurora Elder, Wraithwhale)",
                    "- Traveling Merchant no longer sells Halloween baits",
                    "- Traveling Merchant only shows the Shiny tag on pets that are always Shiny",
                    "- Sell menu no longer shows on top of the Season Pass",
                    "- \"Teleport to Pier\" no longer pops up when jumping in shallow water",
                    "- Streak flame above your head stays on while casting",
                    "- Ice Fishing: no more freezes or missed taps during lag",
                    "- Pond Food Shop foods show their own icon",
                    "- Trading Hub: consumables in your bag say \"Can't use in Trading Hub\"",
                    "- Many bug fixes"
                }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(255, 235, 59),
                Lines = {
                    {
                        Sub = "(Use codes in the Shop)"
                    },
                    "- update15",
                    "- riptide",
                    "- power"
                }
            }
        }
    },
    {
        Name = "Update14",
        Title = "Update 14",
        Sections = {
            {
                Title = "Ice Fishing Event",
                Color = Color3.fromRGB(79, 195, 247),
                Lines = {
                    "- New Ice Fishing island (Level 10, portal in World 1)",
                    "- Fish through the ice hole and use your catch as bait to hook bigger fish",
                    "- 8 stages and 80 new ice fish",
                    "- Earn Ice Shards and spend them at the Ice Merchant",
                    "- Ice Rewards track with the \"Ice Legend\" title",
                    "- 3 new ice pets: Cow, Simurgh & Mammoth",
                    "- 3 new rods at the Ice Merchant: Rimewing, Avalanche & Aurora Veil",
                    "- New ice pond decor",
                    "- Most Ice Shards leaderboard"
                }
            },
            {
                Title = "Yin Yang Event",
                Color = Color3.fromRGB(255, 226, 150),
                Lines = { "- New weather event, the sky splits into night and day!", "- 3 new mutations: Yang & Yin & YinYang", "- Fuse a Yin and a Yang fish on Yin Yang Island to get a YinYang fish (x25)!" }
            },
            {
                Title = "World 5 Mission",
                Color = Color3.fromRGB(76, 217, 100),
                Lines = { "- Open the Gate with the Jungle Key", "- Find the 4 buttons to open the great door under the jungle", "- Place 4 fish and 4 keys to unlock the Emberbloom Rod (Divine)" }
            },
            {
                Title = "Dino Egg",
                Color = Color3.fromRGB(150, 220, 90),
                Lines = { "- New Exclusive egg with 5 new pets" }
            },
            {
                Title = "Rimecleaver Rod",
                Color = Color3.fromRGB(90, 150, 255),
                Lines = { "- New Exclusive limited rod (only 1,000)" }
            },
            {
                Title = "Halloween Ended",
                Color = Color3.fromRGB(255, 138, 31),
                Lines = { "- Thanks for playing! Halloween fish now sell for coins", "- Werewolf, Frankenstein & Demon rods are now skins", "- Other Halloween rods and baits were removed" }
            },
            {
                Title = "Trading",
                Color = Color3.fromRGB(255, 196, 64),
                Lines = { "- Trade slots 8 → 32" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(200, 200, 200),
                Lines = {
                    "- Auto Trail option",
                    "- Buy bait in bulk after Level 15",
                    "- Treasure chest fragments from every unlocked world",
                    "- Streak no longer resets during Auto Enchant and Auto Trail Roll",
                    "- Pond fish swim around the deck",
                    "- Better Task Board rewards",
                    "- Task Board refreshes much quicker",
                    "- Hide Pets setting (yours & others)",
                    "- Fixed Streak aura disappearing after teleport",
                    "- Fixed Boss Summons not working in all worlds",
                    "- Fixed fragments bug from chests",
                    "- Many bug fixes"
                }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(255, 235, 59),
                Lines = {
                    {
                        Sub = "(Use codes in the Shop)"
                    },
                    "- update14",
                    "- ice",
                    "- yinyang"
                }
            }
        }
    },
    {
        Name = "Update13",
        Title = "Update 13",
        Sections = {
            {
                Title = "World 5: Verdant Crown",
                Color = Color3.fromRGB(76, 217, 100),
                Lines = { "- New jungle world (Level 105 + $3T to enter)", "- 46 new jungle fish (5 only at night)", "- Turn the 3 giant wheels to open the Vine Gate", "- New Jungle Egg", "- Cast from the Upper Deck in World 5 for +20% Throw Distance" }
            },
            {
                Title = "Jungle Fuse",
                Color = Color3.fromRGB(0, 220, 160),
                Lines = { "- Fish Fuse shrine behind the Vine Gate (needs 2 players!)", "- Fuse the Jade Temple Arowana and Venus Maw Angler into the Divine Verdant Maw Sovereign", "- You keep the size and mutation of the fish you put in" }
            },
            {
                Title = "Wildfang Rod",
                Color = Color3.fromRGB(170, 230, 90),
                Lines = { "- New Divine rod, buy it at the Fang Shrine in World 5" }
            },
            {
                Title = "Divine Rarity",
                Color = Color3.fromRGB(255, 215, 0),
                Lines = { "- New rarity above Exotic", "- 2 Divine fish in every world (10 total) (1 fuse)", "- Catch one and the whole sea turns gold!" }
            },
            {
                Title = "Season 2: Frozen Deep",
                Color = Color3.fromRGB(150, 225, 255),
                Lines = {
                    "- New Season Pass, the sea freezes over!",
                    "- New bosses: Glacier Tyrant & The Aurora Elder",
                    {
                        Sub = "(Summon them with Glacier Hearts)"
                    },
                    "- 6 new Thawed fish and the \"Thawbreaker\" title",
                    "- Frostbreaker boat on the Golden Pass",
                    "- Snowflake Sigil & Winter Monarch skins"
                }
            },
            {
                Title = "Halloween Week 3",
                Color = Color3.fromRGB(255, 138, 31),
                Lines = { "- 3 new Halloween fish (45 in total)", "- 2 new harpoons: Gilded Reliquary & Wraithchain Harpoon (9 to unlock)", "- Haunted Hollow now opens at Level 8", "- Halloween ends on November 8, get your Hollow Rewards!" }
            },
            {
                Title = "Pond",
                Color = Color3.fromRGB(120, 210, 130),
                Lines = { "- Pull the lever at the Frog Lily Market to spin for decorations", "- New Fish Tank and new pond decor", "- Better pond controls" }
            },
            {
                Title = "Pharaoh Bottle",
                Color = Color3.fromRGB(230, 190, 90),
                Lines = { "- New boat bottle with 5 Pharaoh boats" }
            },
            {
                Title = "New Exclusive Rods",
                Color = Color3.fromRGB(120, 190, 255),
                Lines = { "- Mammoth Relic Rod", "- Frostbrand Rod" }
            },
            {
                Title = "Skin Display",
                Color = Color3.fromRGB(255, 140, 191),
                Lines = { "- Show any skin you own and keep the boost of your equipped skin" }
            },
            {
                Title = "New Bait",
                Color = Color3.fromRGB(255, 90, 70),
                Lines = { "- Dragon Bait (Divine)" }
            },
            {
                Title = "Trading Hub",
                Color = Color3.fromRGB(255, 196, 64),
                Lines = { "- Server list to find other traders", "- Auto Rejoin", "- Music, SFX and Held Fish settings" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(200, 200, 200),
                Lines = { "- New underwater ambience", "- Clearer notifications", "- Tradeable Gamepass Tokens", "- Better performance", "- Many bug fixes" }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(255, 235, 59),
                Lines = {
                    {
                        Sub = "(Use codes in the Shop)"
                    },
                    "- update13",
                    "- verdant",
                    "- divine"
                }
            }
        }
    },
    {
        Name = "Update12",
        Title = "Update 12",
        Sections = {
            {
                Title = "Trading",
                Color = Color3.fromRGB(255, 196, 64),
                Lines = { "- Trade Fish, Pets, Skins & more!", "- New Trading Hub to meet other traders", "- Both players Ready & Confirm to trade" }
            },
            {
                Title = "Harpoon Dive",
                Color = Color3.fromRGB(0, 220, 200),
                Lines = {
                    "- Dive with Old Bones at the Hollow pier",
                    "- Spear fish in the Drowned Graveyard, first person!",
                    "- Hit the green zone to land your catch",
                    {
                        Sub = "(3 hearts, a wrong click breaks one)"
                    },
                    "- 7 harpoons to unlock",
                    "- New Harpoon Fish Index at Old Bones"
                }
            },
            {
                Title = "Treasure Hunting",
                Color = Color3.fromRGB(255, 215, 0),
                Lines = {
                    "- Sunken treasure rises across the sea in every world",
                    "- Drive your boat into a beam and reel it up",
                    "- Trade Doubloons with Captain Fathom for Pearls",
                    {
                        Sub = "(Find his cove in World 1)"
                    }
                }
            },
            {
                Title = "Cathedral Wraithwhale",
                Color = Color3.fromRGB(181, 140, 255),
                Lines = { "- A new boss rises in Haunted Hollow", "- When its bell tolls: x2 Luck, cast now!", "- Catch it for the Cathedral Light relic" }
            },
            {
                Title = "Halloween Week 2",
                Color = Color3.fromRGB(255, 138, 31),
                Lines = {
                    "- 12 new Halloween fish (42 in total)",
                    "- The Hollow is always night now",
                    "- NEW Hollow Rewards: 12 rewards for the Candy Corn you earn",
                    {
                        Sub = "(Claim them at Cerberus, they stay after Halloween!)"
                    },
                    "- Bat & Cerberus pets and the \"Hollow Legend\" title",
                    "- New Candy Corn leaderboard"
                }
            },
            {
                Title = "Bloodmoon Is Back",
                Color = Color3.fromRGB(214, 39, 42),
                Lines = { "- The Bloodmoon mutation event is back!", "- Rarer than before, Bloodlit fish sell for x12" }
            },
            {
                Title = "Pearl Mutation",
                Color = Color3.fromRGB(190, 225, 255),
                Lines = { "- Set a Pearl on any fish (x6 multi)" }
            },
            {
                Title = "Star Upgrader",
                Color = Color3.fromRGB(255, 230, 90),
                Lines = {
                    "- Merge two matching pets into a starred pet",
                    {
                        Sub = "(Up to 3 stars, +5 Max level with every star)"
                    },
                    {
                        Sub = "(On merge Pet XP from both pets gets combined)"
                    }
                }
            },
            {
                Title = "Rod Trails",
                Color = Color3.fromRGB(120, 220, 255),
                Lines = {
                    "- Roll a trail for your rod in the Frostmere ice cave",
                    {
                        Sub = "(Every trail gives extra Luck)"
                    }
                }
            },
            {
                Title = "Boats",
                Color = Color3.fromRGB(89, 191, 255),
                Lines = { "- Boats price rebalance", "- Casting from a boat goes up to 48% further" }
            },
            {
                Title = "Longest Throw",
                Color = Color3.fromRGB(94, 234, 74),
                Lines = { "- Throws can fly much further now", "- Bounce chains are better", "- Longest Throw boards for every world" }
            },
            {
                Title = "New Exclusive Rod",
                Color = Color3.fromRGB(255, 74, 74),
                Lines = { "- Nightmare Sovereign Rod" }
            },
            {
                Title = "Shop",
                Color = Color3.fromRGB(255, 140, 191),
                Lines = {
                    "- New +1 Pet Equip gamepass",
                    "- Auto Sell gamepass now in the shop",
                    "- NEW Restore Streak Potion: get your lost streak back",
                    {
                        Sub = "(Craft it at the Workbench)"
                    }
                }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(200, 200, 200),
                Lines = { "- Claim All button in the Season Pass", "- Season fish can now be mutated", "- Exotic is now neon green, Uncommon darker", "- Others' Effects setting", "- Auto fishing warns you when your bag is full", "- Fewer server crashes & less memory use", "- Better performance", "- Many bug fixes" }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(255, 235, 59),
                Lines = {
                    {
                        Sub = "(Use codes in the Shop)"
                    },
                    "- update12",
                    "- trading",
                    "- harpoon"
                }
            }
        }
    },
    {
        Name = "Update11",
        Title = "Update 11",
        Sections = {
            {
                Title = "Haunted Hollow",
                Color = Color3.fromRGB(255, 138, 31),
                Lines = {
                    "- A spooky new world is here for a limited time!",
                    "- Free for everyone, find it first in Teleport",
                    "- 30 new Halloween fish to catch",
                    "- Earn Candy Corn, the new Halloween currency",
                    {
                        Sub = "(Sell Hollow fish at the Hollow seller)"
                    },
                    "- Your normal rods and baits are cursed in the Hollow!",
                    {
                        Sub = "(Fish with Halloween gear there instead)"
                    },
                    "- 12 Halloween rods & 5 Halloween baits",
                    {
                        Sub = "(Bought with Candy Corn, 6 of the rods have their own VFX)"
                    },
                    "- New Halloween upgrades",
                    "- Ghosts, bats, fog, candles & its own music",
                    "- Catch every Hollow fish to earn the Bat Wing Rod skin",
                    "- Leftover Candy Corn turns into coins when the event ends"
                }
            },
            {
                Title = "Jack O Lure Angler",
                Color = Color3.fromRGB(255, 170, 60),
                Lines = { "- A new boss lurks in Haunted Hollow", "- Watch for his lantern on the water!" }
            },
            {
                Title = "Headless Horseman Quest",
                Color = Color3.fromRGB(170, 120, 255),
                Lines = {
                    "- Find the 10 lost pieces of his ship",
                    {
                        Sub = "(Hidden in World 1, World 2 & the Hollow, some must be fished up!)"
                    },
                    "- Bring them back and get the Hollow Grin ship"
                }
            },
            {
                Title = "Spooky Merchant",
                Color = Color3.fromRGB(179, 102, 255),
                Lines = {
                    "- Always open in Haunted Hollow",
                    "- New stock every hour",
                    {
                        Sub = "(Baits, fish, potions & rare jackpots)"
                    },
                    "- 2 exclusive pets: Bat & Cerberus",
                    {
                        Sub = "(They can also come Shiny!)"
                    },
                    "- 2 exclusive skins: Pumpkin Patch Rod & Bandage Wrap Rod"
                }
            },
            {
                Title = "Cursed Mutation",
                Color = Color3.fromRGB(255, 100, 205),
                Lines = { "- New limited Cursed weather & mutation (x6.5)", "- Only around for Halloween!" }
            },
            {
                Title = "Crafting",
                Color = Color3.fromRGB(89, 191, 255),
                Lines = {
                    "- New Workbench in World 2",
                    "- Fish up Potion Shards, craft 10 into a Potion",
                    "- NEW Ultra Potions: double the effect!",
                    {
                        Sub = "(Craft from 25 Shards)"
                    },
                    "- Craft Keys from 10 Fragments",
                    "- Every recipe has its own timer"
                }
            },
            {
                Title = "Pond Decorations",
                Color = Color3.fromRGB(94, 234, 74),
                Lines = { "- Decorate your Pond!", "- Move, rotate & paint every piece", "- Save up to 3 layouts", "- Like other players' Ponds", "- Pond upgrades now go one slot at a time" }
            },
            {
                Title = "New Exclusive Rods",
                Color = Color3.fromRGB(255, 74, 74),
                Lines = {
                    "- Bloodmoon Count Rod & Jack O Lantern Rod",
                    {
                        Sub = "(Limited: 1,000 Bloodmoon, 1,500 Jack O Lantern!)"
                    }
                }
            },
            {
                Title = "New Enchants",
                Color = Color3.fromRGB(255, 215, 90),
                Lines = { "- Golden Tide: Golden Throws come more often", "- Patience: a big throw every few casts" }
            },
            {
                Title = "Weather & Bosses",
                Color = Color3.fromRGB(0, 248, 227),
                Lines = {
                    "- Weather can't hide from you anymore!",
                    {
                        Sub = "(Every event now comes back within a set time)"
                    },
                    "- Mutated fish are a bit more common",
                    "- Big weather finale before an event ends",
                    "- The King & Queen got epic new entrances",
                    "- Bosses rise with a warning, catches are shown in chat"
                }
            },
            {
                Title = "Social",
                Color = Color3.fromRGB(255, 140, 191),
                Lines = { "- Rare catches show over your head for everyone nearby", "- Party members get gold names, the leader a crown", "- Party bonus is now +2.5% per member", "- Party feed shows your team's Mythic+ catches", "- Friend joined? Get a sell bonus!", "- Profile cards show skin & pet, with Invite & Add Friend", "- Gift thank-you button" }
            },
            {
                Title = "Pets & Pond",
                Color = Color3.fromRGB(243, 119, 0),
                Lines = { "- Pond pets greet you and react to your catches", "- Pond income is now shown per second", "- Shiny pets glint, eggs jiggle before hatching", "- \"See Pets\" preview on egg cards", "- Boats got a wake, engine sound & horn" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(200, 200, 200),
                Lines = {
                    "- Every world has its own ambient sounds",
                    "- Night fishing: lamps light up at dusk",
                    "- New goal bar shows what to save for next",
                    "- GO buttons on quests show you the way",
                    "- PERFECT x3! chains & a running haul total",
                    "- Streak milestones at 100, 250, 500 & 1000",
                    "- New World banner on your first visit",
                    "- Rod Enchants chip on the HUD",
                    "- Inventory tabs show what's new",
                    "- Confirm before selling Secret, Exotic & Exclusive fish",
                    "- Vault storage 250 -> 500, plus sort buttons",
                    "- Stamina bar while swimming",
                    "- 10x button when buying food",
                    "- Pond fish size setting",
                    "- Offline fishing rebalanced",
                    "- Gentle vibration on phones for big moments",
                    "- Smoother panels and buttons",
                    "- Better performance",
                    "- Many bug fixes",
                    {
                        Sub = "(Invisible fish, Index lag, mobile Vault, console swimming, Volcano camera, sounds and more)"
                    }
                }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(255, 235, 59),
                Lines = {
                    {
                        Sub = "(Use codes in the Shop)"
                    },
                    "- update11",
                    "- halloween"
                }
            },
            {
                Title = "Coming Next Week",
                Color = Color3.fromRGB(94, 234, 74),
                Lines = { "- TRADING is coming!" }
            }
        }
    },
    {
        Name = "Update10",
        Title = "Update 10",
        Sections = {
            {
                Title = "Pets",
                Color = Color3.fromRGB(255, 215, 90),
                Lines = {
                    "- Pets are here! 30 to collect",
                    "- 6 eggs: Beach, Forest, Safari, Wild & Primal",
                    {
                        Sub = "(Plus the Exclusive Tail Dragon Egg)"
                    },
                    "- Hatch eggs at the Hatchery in your Pond",
                    {
                        Sub = "(Eggs keep growing while you're offline)"
                    },
                    "- 1 in 100 hatches is Shiny!",
                    "- Pets level up as you fish & get bigger",
                    {
                        Sub = "(They also level up when placed on your Pond!)"
                    },
                    "- Every pet gives a boost",
                    {
                        Sub = "(Luck, Coins, XP, Mutation, Treasure or Golden Throw)"
                    },
                    "- Your pets wander your Pond for visitors to see",
                    "- New Pets tab in the Index"
                }
            },
            {
                Title = "Pet Fishing",
                Color = Color3.fromRGB(0, 248, 227),
                Lines = { "- 8 pets now fish for you!", "- They bring their catch back in their mouths" }
            },
            {
                Title = "Egg Drop & Whale Boss",
                Color = Color3.fromRGB(255, 140, 191),
                Lines = {
                    "- The Blossomisle Whale flies over every 30 minutes",
                    "- It drops pet eggs into the sea for 5 minutes",
                    {
                        Sub = "(Cast to hook them!)"
                    },
                    "- Piranhas chase the eggs you hook!",
                    {
                        Sub = "(5 kinds, some are very rare)"
                    },
                    "- Sometimes the whale stays and you can catch it (10% odds)",
                    "- Catch it for its Relic: x3 eggs & x5 hatch luck"
                }
            },
            {
                Title = "Task Board",
                Color = Color3.fromRGB(243, 119, 0),
                Lines = { "- New Task Board in your Pond", "- Ship cargo out & claim the rewards", "- Every order ends with a pet egg" }
            },
            {
                Title = "Vault",
                Color = Color3.fromRGB(89, 191, 255),
                Lines = { "- New Vault in your Pond", "- Store your fish outside of your inventory" }
            },
            {
                Title = "Traveling Merchant",
                Color = Color3.fromRGB(179, 128, 255),
                Lines = {
                    "- A merchant visits World 1 every 90 minutes",
                    "- New deals every visit",
                    {
                        Sub = "(Eggs, Potions, Chests, Baits & more)"
                    }
                }
            },
            {
                Title = "World 4 Mission",
                Color = Color3.fromRGB(255, 90, 40),
                Lines = { "- New Emberdeep mission", "- Get past the guard & the obstacles", "- Unlock the Magma Rod at the end" }
            },
            {
                Title = "New Exclusive Rod",
                Color = Color3.fromRGB(254, 70, 255),
                Lines = {
                    "- Oni Soulbinder Rod",
                    {
                        Sub = "(With its own throw and body VFX)"
                    }
                }
            },
            {
                Title = "Streak Multiplier",
                Color = Color3.fromRGB(255, 140, 60),
                Lines = { "- Keep your streak going for up to +20% Luck & XP" }
            },
            {
                Title = "Leaderboards & Achievements",
                Color = Color3.fromRGB(237, 243, 0),
                Lines = {
                    "- New Weekly Leaderboards",
                    "- Restyled Top 100 boards",
                    "- 4 new achievement tracks",
                    {
                        Sub = "(Hot Streak, Night Catches, Perfectionist, Mutation Maniac)"
                    },
                    "- Leaderboard Chat Tags"
                }
            },
            {
                Title = "Big Rebalance",
                Color = Color3.fromRGB(78, 241, 75),
                Lines = {
                    "- World 1 is much faster",
                    {
                        Sub = "(Rods & upgrades up to 6x cheaper)"
                    },
                    "- World 2 Unlock: 8M -> 1M",
                    "- World 4 Unlock: 400B -> 60B",
                    {
                        Sub = "(Now unlocks at Level 80)"
                    },
                    "- Cheaper World 3 upgrades",
                    "- More World 4 upgrades to chase",
                    "- Cheaper Pond slots",
                    {
                        Sub = "(12K / 80K / 300K)"
                    }
                }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(123, 255, 114),
                Lines = {
                    "- Reworked tooltips",
                    "- New VFX for Astral Tide & Voidreaper Rods",
                    "- New potion drink animation",
                    "- Relics are back in the Item tab",
                    "- Booths show a ! when you can buy something",
                    "- Auto Fishing continues after a server restart",
                    "- World Key odds are now per fish, not per cast",
                    "- Mobile: hold to keep jumping in water",
                    "- Swimming teleport back button",
                    "- Better performance during events",
                    "- Many bug fixes",
                    {
                        Sub = "(Season Pass scrolling, Daily Rewards & AFK, Capacity Potion, boat collisions)"
                    }
                }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(107, 255, 255),
                Lines = {
                    {
                        Sub = "(Use codes in the Shop)"
                    },
                    "- update10",
                    "- pets"
                }
            }
        }
    },
    {
        Name = "Update9",
        Title = "Update 9",
        Sections = {
            {
                Title = "World 4: Emberdeep",
                Color = Color3.fromRGB(255, 140, 60),
                Lines = {
                    "- A brand new Volcano world",
                    "- 40 new fish to discover",
                    "- Unlocks at Level 65",
                    "- Collect 10 Lava Fragments for a Lava Key",
                    {
                        Sub = "(The Lava Key can be used next week!)"
                    }
                }
            },
            {
                Title = "Season Pass: The Descent",
                Color = Color3.fromRGB(255, 215, 90),
                Lines = {
                    "- Season 1: Sunken Crown",
                    "- Earn Season XP just by fishing",
                    {
                        Sub = "(Daily Quests, Season Fish & a free Daily Gift)"
                    },
                    "- High Tide: x2 XP in the last 5 min of each hour",
                    "- Free track with Boats, Skins & more",
                    "- Golden Line: a second premium track"
                }
            },
            {
                Title = "Boats",
                Color = Color3.fromRGB(89, 191, 255),
                Lines = {
                    "- Boats are here! 25 to collect",
                    {
                        Sub = "(19 at the Shipyard, up to the Phantom Ghost Ship)"
                    },
                    "- 5 Exclusive Boats in the Leviathan Bottle",
                    "- 1 Exclusive Boat in the Season Pass"
                }
            },
            {
                Title = "Lava Mutation",
                Color = Color3.fromRGB(255, 90, 40),
                Lines = {
                    "- New Volcano weather event",
                    {
                        Sub = "(Eruptions, ash skies & a glowing red sea)"
                    },
                    "- Lava bombs turn your fish into Lava",
                    "- The rarest mutation: sells for x12",
                    "- Mutated Pond fish earn more during their event"
                }
            },
            {
                Title = "Night Fish",
                Color = Color3.fromRGB(179, 128, 255),
                Lines = {
                    "- 20 fish that only bite at night",
                    {
                        Sub = "(5 each in World 1, 2, 3 & 4)"
                    },
                    "- Day is 15 minutes, night is 5 minutes"
                }
            },
            {
                Title = "Potions Rework",
                Color = Color3.fromRGB(78, 241, 75),
                Lines = {
                    "- Potions now go into your inventory",
                    "- New XP, Coin, Mutation & Capacity Potions",
                    {
                        Sub = "(Capacity Potion: +5 fish slots)"
                    }
                }
            },
            {
                Title = "New Enchants",
                Color = Color3.fromRGB(254, 70, 255),
                Lines = {
                    "- Stormcaller: +80% Luck in weather events",
                    "- Magpie: Auto Fishing goes for items first",
                    {
                        Sub = "(Chests, cages, scrolls, stones & keys)"
                    },
                    "- New Ultra Enchant: Eclipse",
                    {
                        Sub = "(+80% Luck & +40% Mutation in weather events)"
                    },
                    "- New Ultra Enchant: Autopilot",
                    {
                        Sub = "(Better Auto Fishing: more Perfect casts, best fish)"
                    },
                    "- Reworked Ultra Enchant: Midas",
                    "- Ask the Enchant NPC about your rod's enchant"
                }
            },
            {
                Title = "New Baits & Fish Food",
                Color = Color3.fromRGB(237, 243, 0),
                Lines = {
                    "- 5 new Baits",
                    {
                        Sub = "(Aurora, Dragon, Monarch, Singularity, Infinity)"
                    },
                    "- 5 new Fish Foods",
                    {
                        Sub = "(Crab, Seahorse, Jellyfish, Nautilus, Pearl Clam)"
                    }
                }
            },
            {
                Title = "Rewards",
                Color = Color3.fromRGB(255, 140, 191),
                Lines = { "- New Daily Rewards", "- Free claimable item in the Shop", "- Skins now give boosts" }
            },
            {
                Title = "Fish & Luck",
                Color = Color3.fromRGB(0, 248, 227),
                Lines = { "- Fish sizes have no upper limit anymore", "- Reworked Fish VFX", "- New x24 Luck & Mutation Luck boosts", "- More event environment VFX" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(123, 255, 114),
                Lines = {
                    "- New TopBar menu",
                    {
                        Sub = "(Daily Rewards, Party & Achievements)"
                    },
                    "- Reworked HUD, Shop & Depth sidebar",
                    "- Themed music for every world",
                    "- Swim in the water",
                    "- New overhead holding animation",
                    "- Secret & Exotic count in player stats",
                    "- New settings: fish magnet & teleport cutscene",
                    "- Auto Feed now triggers at 85%",
                    "- Pond income nerfed",
                    "- Many bug fixes & performance improvements"
                }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(107, 255, 255),
                Lines = {
                    {
                        Sub = "(Use codes in the Shop)"
                    },
                    "- update9",
                    "- volcano",
                    "- boats",
                    "- sunkencrown"
                }
            }
        }
    },
    {
        Name = "Update8",
        Title = "Update 8",
        Sections = {
            {
                Title = "Unlockable Exotic Rods & Keys",
                Color = Color3.fromRGB(255, 236, 92),
                Lines = {
                    "- 2 new Exotic Rods to unlock",
                    "- Catch Keys in the water to open their gates",
                    {
                        Sub = "(Sand Key: World 2 | Frozen Key: World 3)"
                    }
                }
            },
            {
                Title = "World Upgrades & Mastery",
                Color = Color3.fromRGB(243, 119, 0),
                Lines = { "- Upgrades are now separate per world", "- New World Mastery rewards", "- Rebalanced World 2 and beyond", "- Fairer Secret & Exotic odds" }
            },
            {
                Title = "42 New Fish",
                Color = Color3.fromRGB(0, 248, 227),
                Lines = {
                    "- 42 new fish, 139 in total",
                    {
                        Sub = "(World 1: +17 | World 2: +13 | World 3: +12)"
                    },
                    "- New Secrets & Exotics in every world",
                    "- New fish VFX & rebuilt models",
                    {
                        Sub = "(Great White Shark, Plesiosaur, Kraken)"
                    },
                    "- Reworked rare catch cutscene"
                }
            },
            {
                Title = "Achievements",
                Color = Color3.fromRGB(237, 243, 0),
                Lines = {
                    "- Added Achievements",
                    {
                        Sub = "(Earn 5 free skins from the final tiers)"
                    },
                    "- New Item Index"
                }
            },
            {
                Title = "New Backpack & Inventory",
                Color = Color3.fromRGB(242, 109, 89),
                Lines = {
                    "- New Backpack & hotbar",
                    {
                        Sub = "(Drag & reorder your slots)"
                    },
                    "- Redesigned Inventory",
                    {
                        Sub = "(Search, Sort, Lock Mode & NEW! badges)"
                    },
                    "- Inventory cap raised to 2500",
                    "- Info Text when holding an item"
                }
            },
            {
                Title = "Mutation Events Rework",
                Color = Color3.fromRGB(78, 241, 75),
                Lines = { "- Huge visual rework for all events", "- New Event & Boss timer board", "- Brighter nights", "- Better performance during events" }
            },
            {
                Title = "New Rod Crates & Skins",
                Color = Color3.fromRGB(254, 70, 255),
                Lines = {
                    "- New Hero, Charm & Pirate Crates",
                    "- New Exclusive Skins",
                    {
                        Sub = "(Astral Tide Rod & Voidreaper Rod)"
                    }
                }
            },
            {
                Title = "Gifting",
                Color = Color3.fromRGB(255, 140, 191),
                Lines = {
                    "- Gift Gamepasses & Products",
                    {
                        Sub = "(Works even if they're offline)"
                    }
                }
            },
            {
                Title = "Bosses",
                Color = Color3.fromRGB(255, 76, 76),
                Lines = { "- Crownbreaker swims in the background", "- Better Secret, Exotic & Boss fights" }
            },
            {
                Title = "Pond Improvements",
                Color = Color3.fromRGB(89, 191, 255),
                Lines = { "- Visit other players' Ponds", "- Mutated label in the Pond menu", "- Highest CPM Leaderboard" }
            },
            {
                Title = "Chat & Community",
                Color = Color3.fromRGB(179, 128, 255),
                Lines = { "- New Catches chat tab", "- Content Creator Title & Chat Tag", "- x2 Throw Speed for group members" }
            },
            {
                Title = "Controller Improvements",
                Color = Color3.fromRGB(191, 242, 102),
                Lines = {
                    "- Better controller support",
                    {
                        Sub = "(Xbox & PlayStation button icons)"
                    }
                }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(123, 255, 114),
                Lines = {
                    "- New Loading Screen",
                    "- Smoother bounces",
                    "- Big catches collect faster",
                    "- Buy x10 Baits",
                    "- Boosted Item Rush",
                    "- Leaderboards update more often",
                    "- /unfavall unlocks all your fish",
                    {
                        Sub = "(Type it in chat)"
                    },
                    "- No more equipping fish while chatting",
                    "- Bug fixes & polish",
                    "- Nitro Boost Rod",
                    {
                        Sub = "(Boost our Discord server to get it)"
                    }
                }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(107, 255, 255),
                Lines = {
                    {
                        Sub = "(Use codes in the Shop)"
                    },
                    "- update8",
                    "- keys"
                }
            }
        }
    },
    {
        Name = "Update7",
        Title = "Update 7",
        Sections = {
            {
                Title = "Toxic Mutation",
                Color = Color3.fromRGB(78, 241, 75),
                Lines = { "- The Toxic Event happens randomly", "- Fish can eat Nuclear Barrels and become Toxic" }
            },
            {
                Title = "Kraken Boss Event",
                Color = Color3.fromRGB(254, 70, 255),
                Lines = { "- Encounter the Kraken while fishing and take on the challenge", "- 1 in 400 chance during the event", "- Catch the Kraken for a x10 Sell Boost" }
            },
            {
                Title = "Map Rework",
                Color = Color3.fromRGB(243, 119, 0),
                Lines = { "- Major reworks to World 2, World 3 & the Pond", "- Improved the separation between the Ocean & Sky", "- Water now gets darker or brighter the further you travel", "- Improved the overall world atmosphere" }
            },
            {
                Title = "Daily Quests",
                Color = Color3.fromRGB(255, 236, 92),
                Lines = { "- Previous unlimited quests have moved into the Daily Quest system", "- Complete new objectives every day for rewards", "- Unlock them by completing Guide Quests" }
            },
            {
                Title = "Pond Improvements",
                Color = Color3.fromRGB(0, 248, 227),
                Lines = { "- Added Auto Feed", "- Added Revive", "- Added a fishable Revive Heart item", "- Added Equip Best", "- Improved overall Pond usability" }
            },
            {
                Title = "New Fishing Gear",
                Color = Color3.fromRGB(237, 243, 0),
                Lines = { "- Added Galaxy Rod (Exotic)", "- Added Chronos Bait (Exotic)", "- Added new Upgrades" }
            },
            {
                Title = "Lucky Chests & Rewards",
                Color = Color3.fromRGB(242, 109, 89),
                Lines = { "- Scrolls & Stones can now be obtained from Lucky Chests", "- Rebalanced Chest Rewards", "- Fish Cages, Chests & other rewards now give better loot", "- Items now spawn more often" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(123, 255, 114),
                Lines = {
                    "- Items can now be Gifted to other players!",
                    "- Improved AFK Rejoin",
                    "- Added new Admin Commands",
                    "- Streak does not expire after rejoin",
                    "- Secret/Exotic fish are now easier to find",
                    "- On PC you can navigate Fishing with A and D or Arrow Keys now",
                    "- See your Friends in Teleport UI",
                    "- Added optional Dev Products while Fishing",
                    "- Fixed Deepnet not giving its +10 bonus on top of upgrades",
                    "- General improvements, bug fixes & polish"
                }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(107, 255, 255),
                Lines = { "- Redeem codes in the Shop menu", "- kraken", "- update7", "- A secret OP code is hidden on the map" }
            }
        }
    },
    {
        Name = "Update6",
        Title = "Update 6",
        Sections = {
            {
                Title = "Rod Enchantments",
                Color = Color3.fromRGB(240, 226, 13),
                Lines = { "- Catch Enchant and Ultra Enchant Stones", "- Get 1 normal and 1 Ultra Enchant on your rod", "- Enchant Altar is in world 2" }
            },
            {
                Title = "New World",
                Color = Color3.fromRGB(43, 248, 239),
                Lines = { "- Frostmere Winter World", "- 28 new Fish", "- New Galaxy Bait", "- Unlock at level 25", "- New Ufo Rod" }
            },
            {
                Title = "Player Tools",
                Color = Color3.fromRGB(38, 251, 43),
                Lines = { "- Unlock many titles", "- Click on player to see stats" }
            },
            {
                Title = "New Events",
                Color = Color3.fromRGB(255, 236, 92),
                Lines = { "- Diamond Frenzy", "- Admin Fish", "- Exotic Swirl", "- Secret Tide", "- Gold Rush", "- Always get a mutation" }
            },
            {
                Title = "Ultra Mutation Scrolls",
                Color = Color3.fromRGB(107, 127, 255),
                Lines = { "- When lucky fish ultra mutation scrolls", "- Better mutation luck at mutation reroll", "- Only upgrade size not downgrade" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(123, 255, 114),
                Lines = { "- Inventory Sorting Buttons", "- Better inventory sorting", "- General Game Improvements & Polish", "- Sell all filter", "- Distance cap has been adjusted", "- Pond menu is sorted" }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(107, 255, 255),
                Lines = {
                    "- Added codes! (Find in Shop UI)",
                    "- frostmere",
                    "- update6",
                    {
                        Sub = "*hidden secret code*"
                    }
                }
            }
        }
    },
    {
        Name = "Update5",
        Title = "Update 5",
        Sections = {
            {
                Title = "Mutation Reroll",
                Color = Color3.fromRGB(255, 106, 108),
                Lines = { "- Fish Mutation Scrolls if lucky", "- Reroll the mutation of your caught fish for a chance at something better!", "- Size up and down your fish", "- 0.1% chance to get Rekin Shark" }
            },
            {
                Title = "Exotic Rarity",
                Color = Color3.fromRGB(184, 103, 255),
                Lines = { "- Added 5 New Exotic Fish to World 1", "- Added 4 New Exotic Fish to World 2", "- Added Secret / Exotic Pull Cutscene", "- Added Secret / Exotic Hatch Minigame" }
            },
            {
                Title = "Big Mouth Fish",
                Color = Color3.fromRGB(110, 209, 255),
                Lines = { "- Feed it every 12 Hours", "- Feeding it grants Permanent Luck boost", "- Complete the Luck boost to get Big Mouth Fish" }
            },
            {
                Title = "New Fishing Gear",
                Color = Color3.fromRGB(255, 236, 92),
                Lines = { "- Angel Rod", "- Nova Bait", "- Tidal Rod Skin", "- Amethyst Rod Skin" }
            },
            {
                Title = "Index & Progression",
                Color = Color3.fromRGB(107, 127, 255),
                Lines = { "- Added Index Rewards", "- Reworked Index Inspect", "- Added New Upgrades", "- Added Serial Numbers to some exclusive Skins" }
            },
            {
                Title = "Fishing Improvements",
                Color = Color3.fromRGB(255, 105, 235),
                Lines = { "- Added Rod Holding Animation", "- Reworked Fishing Pull Out", "- Added Cash Display Below Fish", "- Chance to obtain the Amethyst Rod Skin (0.1%)", "- Many other Free Rewards" }
            },
            {
                Title = "Like Goal",
                Color = Color3.fromRGB(255, 244, 94),
                Lines = { "- Added Like Goal Gifts" }
            },
            {
                Title = "Offline Fishing",
                Color = Color3.fromRGB(120, 215, 255),
                Lines = { "- Offline Fishing can be upgraded" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(123, 255, 114),
                Lines = { "- Added Limited Stock Code", "- Added New Obstacles Setup", "- General Game Improvements & Polish" }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(107, 255, 255),
                Lines = { "- Added codes! (Find in Shop UI)", "- mutations", "- bigfish", "- update5", "- Some Secret Code we wont tell you" }
            }
        }
    },
    {
        Name = "Update4",
        Title = "Update 4",
        Sections = {
            {
                Title = "Rod Skins",
                Color = Color3.fromRGB(123, 255, 244),
                Lines = { "- 2 Limited Stock Rod Skins", "- 5 Exclusive Chest Rod Skins", "- Limited Stock Exclusive Lucky Chest" }
            },
            {
                Title = "New Mutation",
                Color = Color3.fromRGB(184, 103, 255),
                Lines = {
                    "- Cosmic",
                    {
                        Sub = "(The best mutation in the game!)"
                    }
                }
            },
            {
                Title = "Pond World",
                Color = Color3.fromRGB(110, 209, 255),
                Lines = { "- Buy food and upgrade space", "- Explore a brand new Island", "- Put Fish in the Pond to get Cash and Grow!", "- Feed Fish before they die!", "- Claim a Reward after 12 Hours!" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(123, 255, 114),
                Lines = { "- Teleport Button", "- Fish Streak", "- Revamped Obstical Bouncing", "- Improved a lot of VFX", "- Underwater VFX", "- Bounce VFX", "- Claim Free Shark after 12 Hours" }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(107, 255, 255),
                Lines = { "- Added codes! (Find in Shop UI)", "- pond", "- update4", "- skins" }
            }
        }
    },
    {
        Name = "Update3",
        Title = "Update 3",
        Sections = {
            {
                Title = "New Map",
                Color = Color3.fromRGB(123, 255, 244),
                Lines = { "- Map 1 is fully reworked" }
            },
            {
                Title = "Gifting",
                Color = Color3.fromRGB(255, 226, 78),
                Lines = {
                    "- You can gift fish to other players",
                    {
                        Sub = "(Requires level 5)"
                    }
                }
            },
            {
                Title = "Party System",
                Color = Color3.fromRGB(255, 101, 209),
                Lines = { "- Invite Friends and Players to your Party" }
            },
            {
                Title = "New Reward",
                Color = Color3.fromRGB(255, 131, 131),
                Lines = { "- Claim a Reward after 12 Hours!" }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(107, 255, 255),
                Lines = { "- Added codes! (Find in Shop UI)", "- gifting", "- update3" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(123, 255, 114),
                Lines = { "- General Balance Changes", "- Bounce Display", "- Better Throwing Start" }
            }
        }
    },
    {
        Name = "Update2",
        Title = "Update 2",
        Sections = {
            {
                Title = "Auto Fishing",
                Color = Color3.fromRGB(123, 255, 244),
                Lines = { "- You can fish fully AFK now" }
            },
            {
                Title = "Golden Pity",
                Color = Color3.fromRGB(255, 226, 78),
                Lines = { "- Every 10th Throw has x3 Luck" }
            },
            {
                Title = "New Rod",
                Color = Color3.fromRGB(255, 126, 199),
                Lines = { "- Disco Rod (Secret)" }
            },
            {
                Title = "New Items",
                Color = Color3.fromRGB(255, 131, 131),
                Lines = { "- Sunken Items (Auto Sells for money)", "- Chests (Open for Items)", "- Cages (Open for Fishes)" }
            },
            {
                Title = "Codes",
                Color = Color3.fromRGB(107, 255, 255),
                Lines = { "- Added codes! (Find in Shop UI)", "- update2", "- fishing" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(123, 255, 114),
                Lines = { "- Level Leaderboard", "- Better Throwing", "- End Throw", "- Bounce Streak", "- Auto Rejoin", "- Console Support", "- Global Message on Rare Catches" }
            }
        }
    },
    {
        Name = "Update1",
        Title = "Update 1",
        Sections = {
            {
                Title = "World 2",
                Color = Color3.fromRGB(255, 220, 78),
                Lines = { "- Dunehaven", "- 30 New Fish" }
            },
            {
                Title = "Offline Fishing",
                Color = Color3.fromRGB(97, 239, 255),
                Lines = { "- Get Fish while being offline!" }
            },
            {
                Title = "General",
                Color = Color3.fromRGB(123, 255, 114),
                Lines = { "- Tutorial Rework", "- More SFX/VFX" }
            }
        }
    }
}

return t1
