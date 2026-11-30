-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")

return {
    CalmMoments = function(p1) -- CalmMoments | line: 14
        local Moments = rawget(p1.Controllers, "Moments")

        return if Moments and Moments:IsCalm() then Moments else nil
    end,
    Lesson = function(p2, p3) -- Lesson | line: 19
        local Quests = p3.Quests

        return table.find(p2.Config.QuestsConfig.ActiveLineIds(Quests and Quests.Line, true), "LearnUpgrades") ~= nil
    end,
    Stand = function(p4) -- Stand | line: 24
        local v1 = p4.Modules.World.WorldFolder.Get()
        local v2 = v1 and v1:FindFirstChild("NPC_Upgrades", true)

        return if v2 and (v2:IsA("Model") or v2:IsA("BasePart")) then v2 else nil
    end,
    Finish = function(p5) -- Finish | line: 30
        p5.WasRunning = false

        local Moments = rawget(p5.Controllers, "Moments")

        if Moments then
            Moments:GuideEnded("Upgrades")
        end

        p5:EndRequest("Upgrades")
        p5:Clear()
    end,
    Active = function(p6, p7) -- Active | line: 40
        if not p6:CalmMoments() then
            return false
        end

        if not p6:Lesson(p7) then
            return p6.WasRunning
        end

        if not p6:IsRequested("Upgrades") then
            return false
        end

        if not p6.WasRunning then
            p6.WasRunning = true
            p6.AwaySince = os.clock()
            p6.TipUntil = 0
        end

        return true
    end,
    Update = function(p8, p9) -- Update | line: 58
        -- upvalues: Players (copy)
        if p8:Lesson(p9) then
            local v3 = p8:CalmMoments()

            if v3 then
                v3:GuideStarted("Upgrades")
            end

            if p8.TipUntil > 0 then
                if os.clock() >= p8.TipUntil then
                    p8:Finish()
                end
            else
                local v4 = p8:Stand()

                if v4 then
                    p8:StopPulse("LearnUpgradesTeleport")

                    local Character = Players.LocalPlayer.Character
                    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

                    if HumanoidRootPart then
                        local Position = v4:GetPivot().Position
                        local v5 = Position - HumanoidRootPart.Position

                        if Vector2.new(v5.X, v5.Z).Magnitude > 12 then
                            if os.clock() - p8.AwaySince >= 90 then
                                p8:Finish()
                            else
                                p8:SetBanner("Go to the " .. p8:Action("Upgrades"), 1, true)
                                p8:PathTo("LearnUpgrades", Position, true, true)
                            end
                        else
                            p8:ClearPath("LearnUpgrades")
                            p8.TipUntil = os.clock() + 8
                            p8:SetBanner(p8:Action("Capacity") .. ": more fish per cast. " .. p8:Action("Strength") .. ": longer casts.", 2)
                        end
                    end
                else
                    p8:ClearPath("LearnUpgrades")
                    p8:SetBanner("Go to " .. p8:Action(p8.Config.WorldsConfig.DisplayNameOf("World 1") or "World 1"), "World", true)
                    p8:Pulse("LearnUpgradesTeleport", function() -- line: 80
                        -- upvalues: p8 (copy)
                        return p8:TeleportButton()
                    end)
                end
            end
        else
            p8:Finish()

            if p8:LessonDone(p9, "LearnUpgrades") then
                p8:Complete()
            end
        end
    end,
    Stop = function(p10) -- Stop | line: 107
        p10.WasRunning = false

        local Moments = rawget(p10.Controllers, "Moments")

        if Moments then
            Moments:GuideEnded("Upgrades")
        end

        p10:EndRequest("Upgrades")
    end,
    Init = function(p11) -- Init | line: 116
        p11.WasRunning = false
        p11.AwaySince = 0
        p11.TipUntil = 0
    end
}
