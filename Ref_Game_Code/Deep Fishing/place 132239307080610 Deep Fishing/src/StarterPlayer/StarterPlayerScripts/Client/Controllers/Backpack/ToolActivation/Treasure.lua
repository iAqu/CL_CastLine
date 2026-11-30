-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function isPearl(p1) -- line: 7
    if p1 == nil or p1.Info == nil then
        return false
    end

    return p1.Info.Kind == "Pearl"
end

function t1.OnActivated(p2, p3) -- line: 11
    if p3 ~= nil and p3.Info ~= nil and p3.Info.Kind == "Pearl" then
        local Inventory = p2.UI:Get("Inventory")

        if Inventory then
            local InputGuide = p2.UI:Get("InputGuide")

            if InputGuide then
                InputGuide:Dismiss("Pearl")
            end

            local TreasureConfig = p2.Config.TreasureConfig
            local Fish = p2.Content.Item.Fish
            local MutationConfig = p2.Config.MutationConfig
            local Treasure = p2.Events.Client("Treasure")

            Inventory:StartPick({
                Text = "Select a fish to give the Pearl",
                Verb = "Give Pearl",
                Check = function(p4) -- Check | line: 31
                    -- upvalues: TreasureConfig (copy), Fish (copy), MutationConfig (copy)
                    return TreasureConfig.PearlRefusal(Fish, MutationConfig, p4)
                end,
                Confirm = function(p5) -- Confirm | line: 34
                    local Mutation = type(p5.Data) == "table" and p5.Data.Mutation or nil

                    if Mutation then
                        return string.format("Click again: your %s %s loses %s and gets a Pearl", Mutation, p5.Name, Mutation)
                    end

                    return string.format("Click again to give your %s a Pearl", p5.Name)
                end,
                OnPick = function(p6) -- OnPick | line: 41
                    -- upvalues: Treasure (copy)
                    Treasure:Fire(true, "ApplyPearl", p6)
                end
            })
        end
    end
end

function t1.OnEquipped(p7, p8) -- line: 47
    if p8 ~= nil and p8.Info ~= nil and p8.Info.Kind == "Pearl" then
        local InputGuide = p7.UI:Get("InputGuide")

        if InputGuide then
            InputGuide:Open({
                From = "Pearl",
                Action = p7:OpenAction(p8),
                ControllerKey = Enum.KeyCode.ButtonR2
            })
        end
    end
end

function t1.OnUnequipped(p9) -- line: 57
    local InputGuide = p9.UI:Get("InputGuide")

    if InputGuide then
        InputGuide:Dismiss("Pearl")
    end
end

return t1
