-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SkinSourceConfig = require(ReplicatedStorage.Shared.Config.SkinSourceConfig)
local t1 = {
    Sources = {
        ["Divine King Rod"] = {
            Card = "Limited",
            Detail = "Limited stock, bought from its statue in Fernshore."
        },
        ["Divine Queen Rod"] = {
            Card = "Limited",
            Detail = "Limited stock, bought from its statue in Fernshore."
        },
        ["Oni Soulbinder Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 1,000, no longer sold."
        },
        ["Nightmare Sovereign Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 1,000, no longer sold."
        },
        ["Bloodmoon Count Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 3,000, no longer sold."
        },
        ["Jack O Lantern Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 1,500, no longer sold."
        },
        ["Mammoth Relic Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 1,500, no longer sold."
        },
        ["Frostbrand Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 3,000, no longer sold."
        },
        ["Yang Sunflare Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 1,500, sold in the Shop."
        },
        ["Yin Moonfang Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 3,000, sold in the Shop."
        },
        ["Rimecleaver Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 1,000, no longer sold."
        },
        ["Yin Yang Equinox Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 800, sold in the Shop."
        },
        ["Turkey Plume Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 1,000, sold in the Shop."
        },
        ["Cornucopia Rod"] = {
            Card = "Limited",
            Detail = "Limited stock of 500, sold in the Shop."
        },
        ["Tidal Rod"] = {
            Card = "Code",
            Detail = "Handed out by a limited code, 1,000 copies."
        },
        ["Crew Anchor Rod"] = {
            Card = "Crew Lv 15",
            Detail = "Unlocked while your crew is Level 15 or higher. Lost when you leave the crew."
        },
        ["Amethyst Rod"] = {
            Card = "0.1% Like Gift",
            Detail = "A 0.1% reward from a Like Gift."
        },
        ["Nebula Rod"] = {
            Card = "Daily Reward",
            Detail = "Day 7 of the Daily Rewards."
        },
        ["Star Rod"] = {
            Card = "Creator Hub",
            Detail = "Claimed once from the Creator Hub."
        },
        ["Drowned Knight Rod"] = {
            Card = "Season Pass",
            Detail = "Season 1, tier 30 of the free track."
        },
        ["Sunken Sovereign Rod"] = {
            Card = "Golden Line",
            Detail = "Season 1, tier 30 of the Golden Line."
        },
        ["Snowflake Sigil Rod"] = {
            Card = "Season Pass",
            Detail = "Season 2, tier 30 of the free track."
        },
        ["Winter Monarch Rod"] = {
            Card = "Golden Line",
            Detail = "Season 2, tier 30 of the Golden Line."
        },
        ["Shark Rod"] = {
            Card = "Achievement",
            Detail = "The final Angler achievement."
        },
        ["Mariner Rod"] = {
            Card = "Achievement",
            Detail = "The final Long Shot achievement."
        },
        ["Skyward Rod"] = {
            Card = "Achievement",
            Detail = "The final Discovery achievement."
        },
        ["Verdant Rod"] = {
            Card = "Achievement",
            Detail = "The final Mutation Maniac achievement."
        },
        ["Siren Rod"] = {
            Card = "Achievement",
            Detail = "The final Hot Streak achievement."
        },
        ["Sapphire Rod"] = {
            Card = "Achievement",
            Detail = "The final Ricochet achievement."
        },
        ["Maelstrom Rod"] = {
            Card = "Achievement",
            Detail = "The final Heavy Lifter achievement."
        },
        ["Twilight Rod"] = {
            Card = "Achievement",
            Detail = "The final Night Owl achievement."
        },
        ["Arcane Rod"] = {
            Card = "Achievement",
            Detail = "The final Perfectionist achievement."
        }
    }
}

function t1.ChestOf(p1) -- line: 48
    -- upvalues: SkinSourceConfig (copy)
    for v1, v2 in pairs(SkinSourceConfig.ChestPools) do
        for _, v3 in ipairs(v2) do
            if v3.Skin == p1 then
                return v1
            end
        end
    end

    return nil
end

function t1.Lists(p2) -- line: 59
    -- upvalues: t1 (copy)
    if t1.Sources[p2] == nil then
        return t1.ChestOf(p2) ~= nil
    end

    return true
end

return t1
