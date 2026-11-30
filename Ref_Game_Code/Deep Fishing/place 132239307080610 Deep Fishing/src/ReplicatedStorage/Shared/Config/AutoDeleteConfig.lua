-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    NONE_KEY = "None",
    KEEP_NOTHING = "Nothing",
    Rarities = require(script.Parent.RarityConfig).Order,
    GrantXP = false,
    SellGrantsXP = true
}

function t1.Defaults() -- line: 13
    -- upvalues: t1 (copy)
    return {
        Enabled = false,
        Rarities = {},
        Mutations = {
            [t1.NONE_KEY] = true
        },
        KeepFrom = {}
    }
end

return t1
