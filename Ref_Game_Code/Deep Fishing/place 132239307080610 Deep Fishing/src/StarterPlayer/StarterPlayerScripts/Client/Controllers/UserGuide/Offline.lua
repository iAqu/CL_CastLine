-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")

return {
    CalmMoments = function(p1) -- CalmMoments | line: 16
        local Moments = rawget(p1.Controllers, "Moments")

        return if Moments and Moments:IsCalm() then Moments else nil
    end,
    Lesson = function(p2, p3) -- Lesson | line: 21
        local Quests = p3.Quests

        return table.find(p2.Config.QuestsConfig.ActiveLineIds(Quests and Quests.Line, true), "LearnOffline") ~= nil
    end,
    Npc = function(p4) -- Npc | line: 26
        local v1 = p4.Modules.World.WorldFolder.Get()
        local v2 = v1 and v1:FindFirstChild("NPC_Offline", true)

        return if v2 and (v2:IsA("Model") or v2:IsA("BasePart")) then v2 else nil
    end,
    Finish = function(p5) -- Finish | line: 32
        p5.WasRunning = false

        local Moments = rawget(p5.Controllers, "Moments")

        if Moments then
            Moments:GuideEnded("Offline")
        end

        p5:EndRequest("Offline")
        p5:Clear()
    end,
    Active = function(p6, p7) -- Active | line: 42
        if not p6:CalmMoments() then
            return false
        end

        if not p6:Lesson(p7) then
            return p6.WasRunning or p6.SawOpen
        end

        p6.SawOpen = true

        if not p6:IsRequested("Offline") then
            return false
        end

        if not p6.WasRunning then
            p6.WasRunning = true
            p6.AwaySince = os.clock()
        end

        return true
    end,
    Update = function(p8, p9) -- Update | line: 60
        -- upvalues: Players (copy)
        if p8:Lesson(p9) then
            local v3 = p8:CalmMoments()

            if v3 then
                v3:GuideStarted("Offline")
            end

            local v4 = p8:Npc()

            if v4 then
                p8:StopPulse("LearnOfflineTeleport")

                local Character = Players.LocalPlayer.Character
                local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                if HumanoidRootPart then
                    local Position = v4:GetPivot().Position
                    local v5 = Position - HumanoidRootPart.Position

                    if Vector2.new(v5.X, v5.Z).Magnitude > 10 then
                        if os.clock() - p8.AwaySince >= 90 then
                            p8:Finish()
                        else
                            p8:SetBanner("Talk to the " .. p8:Action("Offline Fisher"), 1, true)
                            p8:PathTo("LearnOffline", Position, true, true)
                        end
                    else
                        p8:ClearPath("LearnOffline")
                        p8:SetBanner("Talk to him to " .. p8:Action("unlock") .. " your net", 2)
                    end
                end
            else
                p8:ClearPath("LearnOffline")
                p8:SetBanner("Go to " .. p8:Action(p8.Config.WorldsConfig.DisplayNameOf("World 1") or "World 1"), "World", true)
                p8:Pulse("LearnOfflineTeleport", function() -- line: 79
                    -- upvalues: p8 (copy)
                    return p8:TeleportButton()
                end)
            end
        else
            p8.SawOpen = false
            p8:Finish()

            if p8:LessonDone(p9, "LearnOffline") then
                p8:Celebrate("Your net fishes while you're away. Come back tomorrow!", 6)
                p8.Modules.Sound.Play("Magical_Shield")
                p8:ReportGuide("Offline", "Done")
            end
        end
    end,
    Stop = function(p10) -- Stop | line: 105
        p10.WasRunning = false

        local Moments = rawget(p10.Controllers, "Moments")

        if Moments then
            Moments:GuideEnded("Offline")
        end

        p10:EndRequest("Offline")
    end,
    Init = function(p11) -- Init | line: 114
        p11.WasRunning = false
        p11.SawOpen = false
        p11.AwaySince = 0
    end
}
