-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local Tutorial = require(game.ReplicatedStorage.Shared.Events.Tutorial)

return {
    Server = function(p1) -- Server | line: 8
        -- upvalues: Players (copy), Tutorial (copy)
        local t2 = {}
        local v1 = {}

        local function snapshot() -- line: 12
            -- upvalues: p1 (copy), Players (copy), Tutorial (copy)
            local t3 = {}

            for _, player in ipairs(Players:GetPlayers()) do
                local Profile = p1.Server.ProfileStore:GetProfile(player, nil, true)
                local v2 = Profile and Tutorial.Describe(Profile.Data.Tutorial)

                if v2 then
                    t3[tostring(player.UserId)] = v2
                end
            end

            return t3
        end

        local function differs(p2, p3) -- line: 24
            for v3, v4 in pairs(p2) do
                if p3[v3] ~= v4 then
                    return true
                end
            end

            for v5 in pairs(p3) do
                if p2[v5] == nil then
                    return true
                end
            end

            return false
        end

        p1.Events.Server("TutorialWatch"):Connect(function(p4) -- line: 38
            -- upvalues: p1 (copy), t2 (copy), snapshot (copy)
            if p1.Config.CMDR:CanWatchTutorial(p4) then
                t2[p4] = true
                p1.Events.Server("TutorialWatch"):Fire(true, p4, (snapshot()))
            end
        end)
        Players.PlayerRemoving:Connect(function(p5) -- line: 47
            -- upvalues: t2 (copy)
            t2[p5] = nil
        end)
        task.spawn(function() -- line: 51
            -- upvalues: p1 (copy), t2 (copy), v1 (ref), snapshot (copy), differs (copy)
            while true do
                task.wait(1)

                if next(t2) ~= nil then
                    local v6 = snapshot()

                    if differs(v1, v6) then
                        v1 = v6

                        for v7 in pairs(t2) do
                            p1.Events.Server("TutorialWatch"):Fire(true, v7, v6)
                        end
                    end
                end
            end
        end)
    end
}
