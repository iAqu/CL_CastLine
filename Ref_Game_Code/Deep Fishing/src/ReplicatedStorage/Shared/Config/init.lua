-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    GroupId = 34744238,
    EventId = "6211622933570388526",
    FavoritePromptAtCasts = 12,
    DebugUIFramework = false,
    MusicVolume = game:GetService("RunService"):IsStudio() and 0 or 0.03125,
    PlaceIds = {
        Tester = {
            Place = 134617004835659,
            TradingHub = 136603802233189
        },
        Main = {
            Place = 132239307080610,
            TradingHub = 74563852070459
        }
    }
}

for _, child in script:GetChildren() do
    if child:IsA("ModuleScript") then
        t1[child.Name] = require(child)
    end
end

return t1
