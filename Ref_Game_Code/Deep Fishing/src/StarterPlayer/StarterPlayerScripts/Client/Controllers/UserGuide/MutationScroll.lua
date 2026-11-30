-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {}

local function unmutated(p1) -- line: 12
    local v1 = table.clone(p1.Data or {})

    v1.Mutation = nil
    v1.Mutations = nil

    local v2 = table.clone(p1)

    v2.Data = v1

    return v2
end

function t1.Dealer(p2) -- line: 21
    return (rawget(p2.Controllers.Map, "MutationDealer"))
end

function t1.HasScroll(p3, p4) -- line: 25
    return p3.Config.MutationRerollConfig.CountFor(p4.Inventory, false) > 0
end

function t1.BestFish(p5, p6) -- line: 29
    -- upvalues: Players (copy)
    if not p5.BestDirty then
        return p5.Best
    end

    p5.BestDirty = false

    local n1 = -1
    local v3

    for v4, v5 in pairs(p6.Inventory or {}) do
        if type(v5) == "table" and v5.Type == "Fish" and p5.Content.Item.Fish:CanMutate(v5.Name) then
            local Item = p5.Services.Item
            local LocalPlayer = Players.LocalPlayer
            local v6 = table.clone(v5.Data or {})

            v6.Mutation = nil
            v6.Mutations = nil

            local v7 = table.clone(v5)

            v7.Data = v6

            local v8 = Item:GetSellValue(LocalPlayer, v7) or 0

            if n1 < v8 then
                n1 = v8
                v3 = v4
            end
        end
    end

    p5.Best = v3

    return v3
end

function t1.SpinButton(p7) -- line: 47
    local MutationReroll = p7.UI:Get("MutationReroll")
    local v9 = MutationReroll and MutationReroll.Spin

    return if v9 and v9:IsA("GuiObject") then v9 else nil
end

function t1.Active(p8, p9) -- line: 53
    local v10 = p9.MutationGuide or -1

    if v10 >= 100 then
        return p8.WasRunning
    end

    local Moments = rawget(p8.Controllers, "Moments")
    local v11 = Moments ~= nil and Moments:IsCalm()

    if v10 < 0 and not v11 then
        return false
    end

    if v11 then
        local Quests = p9.Quests

        if not table.find(p8.Config.QuestsConfig.ActiveLineIds(Quests and Quests.Line, true), "LearnMutation") then
            return p8.WasRunning
        end

        if not p8:IsRequested("MutationScroll") then
            return false
        end
    end

    return p8:HasScroll(p9)
end

function t1.Finish(p10, p11) -- line: 75
    if p11 and p11.Active then
        p10:ClearSpotlight()

        return
    end

    p10.WasRunning = false

    local Moments = rawget(p10.Controllers, "Moments")

    if Moments then
        Moments:GuideEnded("MutationScroll")
    end

    p10:EndRequest("MutationScroll")
    p10:Complete()
end

function t1.Stop(p12) -- line: 89
    local Moments = rawget(p12.Controllers, "Moments")

    if Moments then
        Moments:GuideEnded("MutationScroll")

        if Moments:IsCalm() then
            p12.WasRunning = false
            p12:EndRequest("MutationScroll")
        end
    end
end

function t1.Update(p13, p14) -- line: 100
    local v12 = p13:Dealer()

    if (p14.MutationGuide or -1) >= 100 then
        p13:Finish(v12)
    else
        local Moments = rawget(p13.Controllers, "Moments")
        local v13 = Moments ~= nil and Moments:IsCalm()

        if v13 then
            local Quests = p14.Quests

            if not table.find(p13.Config.QuestsConfig.ActiveLineIds(Quests and Quests.Line, true), "LearnMutation") then
                if p13:LessonDone(p14, "LearnMutation") then
                    p13:Finish(v12)
                else
                    p13:Stop()
                    p13:Clear()
                end

                return
            end

            Moments:GuideStarted("MutationScroll")
        end

        p13.WasRunning = true

        if v12 then
            local v14 = v12.Prompt and v12.Prompt.Instance
            local v15 = p13:HeldItem(p14)
            local v16 = v15 ~= nil and v15.Name == p13.Config.MutationRerollConfig.ScrollItem
            local v17 = v12:PromptAttachment()

            if v17 then
                p13:StopPulse("MutationScrollTeleport")

                if v12.Active then
                    p13:ClearPath("MutationScroll")
                    p13:ClearHighlight()
                    p13:HideBanner()

                    if v12.Busy then
                        p13:ClearSpotlight()
                    else
                        p13:Spotlight("MutationScrollSpin", function() -- line: 157
                            -- upvalues: p13 (copy)
                            return p13:SpinButton()
                        end, {
                            Arrow = true,
                            Fit = true
                        })

                        local v18 = p13.Modules.UI.Spotlight:Gui()

                        if v18 and not p13.Kept then
                            p13.Kept = true
                            p13.Modules.UI.HideAll.Keep(v18)
                        end
                    end
                else
                    p13.Kept = false

                    if p13:AtPrompt(v14) then
                        p13:ClearPath("MutationScroll")
                        p13:ClearHighlight()

                        local v19 = v12:HoldingFish()

                        if v19 and v15 and p13.Content.Item.Fish:CanMutate(v15.Name) then
                            p13:ClearSpotlight()
                            p13:PromptBanner(v14, p13:Action("Reroll"), 3)
                        else
                            local v20 = p13:BestFish(p14)

                            p13:SetBanner(if v19 then "This fish " .. p13:Action("can't be mutated") elseif p13:SlotsFull(p14, v20) then "Unequip a " .. p13:Action("Fish") else "Equip a " .. p13:Action("Fish"), 2)
                            p13:SpotlightFish(p14, v20)
                        end
                    else
                        p13:ClearSpotlight()

                        if v16 then
                            p13:SetBanner("Go to the " .. p13:Action("Mutation Dealer"), 1, v13)
                            p13:PathTo("MutationScroll", v17, true, v13)
                            p13:Highlight(v12.DealerModel)
                        else
                            p13:ClearPath("MutationScroll")
                            p13:ClearHighlight()

                            if v13 then
                                p13:SetBanner("Equip your " .. p13:Action("Mutation Scroll"), 1)
                            else
                                p13:HideBanner()
                            end
                        end
                    end
                end
            else
                p13:ClearPath("MutationScroll")
                p13:ClearHighlight()
                p13:ClearSpotlight()

                if v16 or v13 then
                    p13:SetBanner("Go to " .. p13:Action(p13.Config.WorldsConfig.DisplayNameOf("World 1") or "World 1"), "World", v13)
                    p13:Pulse("MutationScrollTeleport", function() -- line: 138
                        -- upvalues: p13 (copy)
                        return p13:TeleportButton()
                    end)
                else
                    p13:StopPulse("MutationScrollTeleport")
                    p13:HideBanner()
                end
            end
        else
            p13:Clear()
        end
    end
end

function t1.Init(p15) -- line: 204
    p15.WasRunning = false
    p15.Kept = false
    p15.Best = nil
    p15.BestDirty = true
    p15.PlayerData:OnUpdate("Inventory", function() -- line: 209
        -- upvalues: p15 (copy)
        p15.BestDirty = true
    end)
end

return t1
