-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SkinOfferConfig = require(ReplicatedStorage.Shared.Config.SkinOfferConfig)
local t1 = {}

for _, v1 in ipairs(SkinOfferConfig.Display) do
    table.insert(t1, {
        Skin = v1
    })
end

return require(script.Parent.Parent["World 1"].VoidReaper.DivineStatue).new("LimitedRodDisplay", t1)
