-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local AvatarEditorService = game:GetService("AvatarEditorService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Tutorial = require(ReplicatedStorage.Shared.Events.Tutorial)

return {
    Busy = function(p1) -- Busy | line: 11
        local ThrowCinematic = p1.Controllers.ThrowCinematic

        if ThrowCinematic.Active or rawget(ThrowCinematic, "OutroToken") then
            return true
        end

        return #p1.UI.Manager.Opened.Frames > 0
    end,
    WhenIdle = function(p2, p3) -- WhenIdle | line: 19
        task.spawn(function() -- line: 20
            -- upvalues: p2 (copy), p3 (copy)
            local n1 = 0

            while true do
                if p2:Busy() then
                    n1 = 0
                    task.wait(0.25)
                    continue
                end

                n1 += 0.25

                if p2.Config.StarterPackConfig.IdleBeforePrompt <= n1 then
                    break
                end

                task.wait(0.25)
            end

            p3()
        end)
    end,
    Fire = function(p4) -- Fire | line: 37
        -- upvalues: AvatarEditorService (copy)
        local function v1() -- line: 38
            -- upvalues: p4 (copy), AvatarEditorService (copy)
            AvatarEditorService:PromptSetFavorite(p4.Config.PlaceIds.Main.Place, Enum.AvatarItemType.Asset, true)
        end

        local ok, result = pcall(v1)

        if not ok then
            warn(string.format("favorite_prompt_failed: %s", (tostring(result))))
        end

        return ok
    end,
    Prompt = function(p5) -- Prompt | line: 47
        local Moments = rawget(p5.Controllers, "Moments")

        if not (Moments and Moments:IsCalm()) then
            p5:WhenIdle(function() -- line: 54
                -- upvalues: p5 (copy)
                p5:Fire()
            end)
        else
            p5.Wanted = true
            p5:TryCalm()
        end
    end,
    TryCalm = function(p6) -- TryCalm | line: 59
        if p6.Wanted and not p6.Requested then
            local v3 = p6.PlayerData:Get()
            local v2 = v3 and v3.Stats and v3.Stats.Casts or 0

            if p6.SawRare or not (v2 < p6.Config.MomentsConfig.FAV_FALLBACK_CASTS) then
                p6.Requested = true
                p6.Controllers.Moments:Request("Favorite", function() -- line: 69
                    -- upvalues: p6 (copy)
                    return p6:Fire()
                end)
            end
        end
    end,
    WatchRare = function(p7) -- WatchRare | line: 74
        -- upvalues: Tutorial (copy)
        local RarityConfig = p7.Config.RarityConfig
        local v4 = RarityConfig.GetOrder(p7.Config.MomentsConfig.FAV_RARITY) or 1e999

        p7.Events.Client("FishesReceivedNotification"):Connect(function(p8, p9) -- line: 77
            -- upvalues: p7 (copy), RarityConfig (copy), v4 (copy), Tutorial (copy)
            if not p7.SawRare and type(p8) == "table" and (not p9 or not p9.Offline) then
                local v5 = p7.PlayerData:Get()

                if not (v5 and Tutorial.IsDone(v5.Tutorial)) then
                    return
                end

                local _ipairs = ipairs
                local v6 = if p8.Name then { p8 } else p8

                for _, v7 in _ipairs(v6) do
                    if (RarityConfig.GetOrder(v7.Rarity) or 0) >= v4 then
                        p7.SawRare = true
                        break
                    end
                end

                p7:TryCalm()
            end
        end)
        p7.PlayerData:OnUpdate("Stats", function() -- line: 93
            -- upvalues: p7 (copy)
            p7:TryCalm()
        end)
    end,
    Init = function(p10) -- Init | line: 98
        p10.Wanted = false
        p10.Requested = false
        p10.SawRare = false
        p10:WatchRare()
        p10.Events.Client("StarterPackOffer"):Connect(function(p11) -- line: 103
            -- upvalues: p10 (copy)
            if p11 == "Favorite" then
                p10:Prompt()
            end
        end)
    end
}
