-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")

return {
    Mouth = function(p1) -- Mouth | line: 17
        return (rawget(p1.Controllers.Map, "BigMouthFish"))
    end,
    CalmMoments = function(p2) -- CalmMoments | line: 21
        local Moments = rawget(p2.Controllers, "Moments")

        return if Moments and Moments:IsCalm() then Moments else nil
    end,
    Fed = function(p3, p4) -- Fed | line: 26
        local BigMouth = p4.BigMouth

        if type(BigMouth) ~= "table" then
            return false
        end

        if p3:CalmMoments() then
            return (BigMouth.Feeds or 0) >= 1
        end

        if (BigMouth.Feeds or 0) >= 1 then
            return true
        end

        return (BigMouth.Progress or 0) > 0
    end,
    HeldKg = function(p5, p6) -- HeldKg | line: 37
        -- upvalues: Players (copy)
        if not p5.KgDirty then
            return p5.Kg
        end

        p5.KgDirty = false

        local Fish = p5.Content.Item.Fish
        local n1 = 0

        for v1, v2 in pairs(p6.Inventory or {}) do
            if type(v2) == "table" and v2.Type == "Fish" and p5.Services.Backpack:CanUseItem(Players.LocalPlayer, v1, {
                ExpectedType = "Fish"
            }) then
                n1 += Fish:GetWeight(v2) or 0
            end
        end

        p5.Kg = n1

        return n1
    end,
    ShouldStartCalm = function(p7, p8, _) -- ShouldStartCalm | line: 53
        local find, ActiveLineIds, v3, v4

        if (p8.Tutorial or 0) < 100 then
            v4 = true
        elseif p7:IsRequested("BigMouth") then
            local Quests = p8.Quests

            find = table.find
            ActiveLineIds = p7.Config.QuestsConfig.ActiveLineIds
            v3 = Quests and Quests.Line
            v4 = false
        else
            v4 = true
        end

        if v4 then
            return false
        end

        if find(ActiveLineIds(v3, true), "LearnBigMouth") then
            local v5 = p8.BigMouth or {}
            local v6 = (v5.Goal or 0) - (v5.Progress or 0)
            local v7 = p7:HeldKg(p8)

            if not (v6 > 0 and v7 < v6) then
                return true
            end

            p7.Utils.Messaging.Notification({
                Duration = 4,
                Text = string.format("Catch <font color=\"#FFC800\">%d Kg</font> more fish for the Big Mouth", (math.ceil(v6 - v7)))
            })
        end

        p7:EndRequest("BigMouth")

        return false
    end,
    FeedFish = function(p10, p11) -- FeedFish | line: 73
        -- upvalues: Players (copy)
        if not p10.FeedDirty then
            return p10.Feed
        end

        p10.FeedDirty = false

        local n2 = 1e999
        local v9

        for v10, v11 in pairs(p11.Inventory or {}) do
            if type(v11) == "table" and v11.Type == "Fish" and p10.Services.Backpack:CanUseItem(Players.LocalPlayer, v10, {
                ExpectedType = "Fish"
            }) then
                local v12 = p10.Services.Item:GetSellValue(Players.LocalPlayer, v11) or 0

                if v12 < n2 then
                    n2 = v12
                    v9 = v10
                end
            end
        end

        p10.Feed = v9

        return p10.Feed
    end,
    NoteSales = function(p12) -- NoteSales | line: 92
        local v13 = p12.PlayerData:Get()

        if v13 then
            v13 = type(v13.Stats) == "table" and v13.Stats.Sales
        end

        if type(v13) == "number" then
            if p12.Sales ~= nil and p12.Sales < v13 then
                p12.SoldAt = os.clock()
            end

            p12.Sales = v13
        end
    end,
    ShouldStart = function(p13, p14) -- ShouldStart | line: 104
        local v14 = p13:CalmMoments()

        if v14 then
            return p13:ShouldStartCalm(p14, v14)
        end

        if not p13.Dismissed and p13.SoldAt then
            local v15 = os.clock() - p13.SoldAt

            if not (p13.SoldAt - p13.JoinedAt < 120) and not (v15 < 3) and not (v15 > 15) then
                local v16 = p13:Mouth()

                if not (v16 and v16.Prompt and v16.Prompt.Instance) then
                    return false
                end

                if (p14.Tutorial or 0) >= 100 and (p14.Level or 1) >= 4 then
                    return not p13:AnyInterfaceOpen() and p13:FeedFish(p14) ~= nil
                end

                return false
            end
        end

        return false
    end,
    Active = function(p15, p16) -- Active | line: 127
        if p15:Fed(p16) then
            return p15.WasRunning
        end

        if p15.WasRunning then
            if p15:CalmMoments() then
                local Quests = p16.Quests
                local v17 = table.find(p15.Config.QuestsConfig.ActiveLineIds(Quests and Quests.Line, true), "LearnBigMouth") ~= nil

                if not p15:IsRequested("BigMouth") or not v17 then
                    p15.WasRunning = false

                    return false
                end
            end

            return not p15.Dismissed
        end

        if p15:ShouldStart(p16) then
            p15.WasRunning = true
            p15.AwaySince = os.clock()
        end

        return p15.WasRunning
    end,
    EndCalm = function(p17) -- EndCalm | line: 149
        local Moments = rawget(p17.Controllers, "Moments")

        if Moments then
            Moments:GuideEnded("BigMouth")
        end

        p17:EndRequest("BigMouth")
    end,
    Stop = function(p18) -- Stop | line: 157
        p18.AwaySince = nil
        p18:EndCalm()
    end,
    Dismiss = function(p19) -- Dismiss | line: 162
        p19.WasRunning = false
        p19:EndCalm()

        if not p19:CalmMoments() then
            p19.Dismissed = true
        end
    end,
    Update = function(p20, p21) -- Update | line: 171
        if p20:Fed(p21) then
            p20.WasRunning = false
            p20:EndCalm()
            p20:Complete()
        else
            local v18 = p20:CalmMoments()

            if v18 then
                v18:GuideStarted("BigMouth")
            end

            local v19 = p20:Mouth()
            local v20 = v19 and v19.Prompt and v19.Prompt.Instance
            local v21 = v20 ~= nil and p20:AtPrompt(v20)

            if v21 then
                p20.AwaySince = nil
            else
                p20.AwaySince = p20.AwaySince or os.clock()

                if os.clock() - p20.AwaySince >= 60 then
                    p20:Dismiss()

                    return
                end
            end

            if not (p20:FeedFish(p21) ~= nil or v19 and v19:HoldingFish()) then
                p20:Dismiss()
            elseif v20 then
                p20:StopPulse("BigMouthTeleport")

                if v21 then
                    p20:ClearPath("BigMouth")
                    p20:ClearHighlight()

                    if v19:HoldingFish() then
                        p20:ClearSpotlight()
                        p20:PromptBanner(v20, p20:Action("Feed"), 3)
                    else
                        local v23 = p20:HeldItem(p21)
                        local v24 = p20:FeedFish(p21)

                        p20:SetBanner(if v23 and v23.Type == "Fish" then "This fish is " .. p20:Action("locked") elseif p20:SlotsFull(p21, v24) then "Unequip a " .. p20:Action("Fish") else "Equip a " .. p20:Action("Fish"), 2)
                        p20:SpotlightFish(p21, v24)
                    end
                else
                    p20:ClearSpotlight()
                    p20:SetBanner("Go to the " .. p20:Action("Big Mouth"), 1, v18 ~= nil)
                    p20:PathTo("BigMouth", v20.Parent, true, v18 ~= nil)
                    p20:Highlight(v19.Model)
                end
            else
                p20:ClearPath("BigMouth")
                p20:ClearHighlight()
                p20:ClearSpotlight()
                p20:SetBanner("Go to " .. p20:Action(p20.Config.WorldsConfig.DisplayNameOf("World 1") or "World 1"), "World", v18 ~= nil)
                p20:Pulse("BigMouthTeleport", function() -- line: 205
                    -- upvalues: p20 (copy)
                    return p20:TeleportButton()
                end)
            end
        end
    end,
    Init = function(p22) -- Init | line: 237
        p22.WasRunning = false
        p22.Dismissed = false
        p22.JoinedAt = os.clock()
        p22.SoldAt = nil
        p22.AwaySince = nil
        p22.Sales = nil
        p22.Feed = nil
        p22.FeedDirty = true
        p22.Kg = 0
        p22.KgDirty = true
        p22:NoteSales()
        p22.PlayerData:OnUpdate("Inventory", function() -- line: 249
            -- upvalues: p22 (copy)
            p22.FeedDirty = true
            p22.KgDirty = true
        end)
        p22.PlayerData:OnUpdate("BigMouth", function() -- line: 253
            -- upvalues: p22 (copy)
            p22.FeedDirty = true
            p22.KgDirty = true
        end)
        p22.PlayerData:OnUpdate("EquippedFish", function() -- line: 257
            -- upvalues: p22 (copy)
            p22.FeedDirty = true
            p22.KgDirty = true
        end)
        p22.PlayerData:OnUpdate("Stats", function() -- line: 261
            -- upvalues: p22 (copy)
            p22:NoteSales()
        end)
    end
}
