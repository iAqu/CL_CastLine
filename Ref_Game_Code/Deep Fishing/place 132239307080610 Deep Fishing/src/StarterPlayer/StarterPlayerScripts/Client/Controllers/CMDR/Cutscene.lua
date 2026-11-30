-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local t2 = {
    Maze = {
        World = "World 2",
        Module = "SunTemple",
        Gate = "MazeGate"
    },
    Cave = {
        World = "World 3",
        Module = "CrystalKeep",
        Gate = "CaveGate"
    },
    Roots = {
        World = "World 5",
        Module = "Gate",
        Gate = "VineGate"
    }
}
local t3 = {
    SunkenKing = "Sunken",
    SunkenQueen = "SunkenQueen",
    GlacierTyrant = "GlacierTyrant",
    AuroraElder = "AuroraElder"
}

return {
    PlayGate = function(_, p2) -- PlayGate | line: 17
        local v1 = script.Parent.Parent.Islands.IslandMisc:FindFirstChild(p2.World)
        local v2 = v1 and v1:FindFirstChild(p2.Module)

        if not v2 then
            return
        end

        local v3 = require(v2)

        if v3.WorldModel and v3.WorldModel:IsDescendantOf(workspace) and v3.WorldModel:FindFirstChild(p2.Gate, true) then
            v3:PlayUnlockScene()
        else
            warn(string.format("[CMDR] %s cutscene: %s is not loaded", p2.Module, p2.World))
        end
    end,
    PlayFishMerge = function(_) -- PlayFishMerge | line: 32
        local v4 = script.Parent.Parent.Islands.IslandMisc:FindFirstChild("World 5")
        local FishMerge = v4 and v4:FindFirstChild("FishMerge")

        if FishMerge then
            require(FishMerge):PreviewScene()
        end
    end,
    Run = function(p4, p5) -- Run | line: 40
        -- upvalues: Exact (copy), t2 (copy), t3 (copy)
        local Scene = p5.Scene
        local Cutscene = p4.Controllers.Cutscene

        if Scene == "Boat" or Scene == "BoatShort" then
            Cutscene:PreviewTravel(p4.Config.WorldsConfig.KeyFromUIName((p4.PlayerData:Get() or {}).World) or "World 1", Scene == "BoatShort")
        elseif t2[Scene] then
            p4:PlayGate(t2[Scene])
        elseif Scene == "FishMerge" then
            p4:PlayFishMerge()
        elseif Scene == "Leviathan" then
            Cutscene:PlayScene("LeviathanCatch")
        elseif Scene == "FirstJoin" then
            Cutscene:PlayScene("FirstJoin")
        elseif Scene == "Trailer" then
            Cutscene:PlayScene("Trailer")
        elseif Scene == "HalloweenStory" then
            Cutscene:PlayScene("HalloweenStory", Cutscene:StoryArgs(p4.PlayerData:Get() or {}))
        elseif t3[Scene] then
            Cutscene:PlayCrownSummon(t3[Scene], false)
        elseif Scene == "EscGift" then
            p4.Controllers.Map.EarlyLeaveReward:Replay()
        elseif table.find(p4.Config.CutsceneConfig.Premieres, Scene) then
            Cutscene:Premiere(Scene, Exact() + p4.Config.CutsceneConfig.ReplayLead)
        end
    end
}
