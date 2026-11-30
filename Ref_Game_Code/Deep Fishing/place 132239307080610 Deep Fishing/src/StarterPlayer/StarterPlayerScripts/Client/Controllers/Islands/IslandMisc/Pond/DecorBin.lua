-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {
    Proximity = false,
    Hitbox = false,
    Active = false,
    Thread = false
}

function t1.ClosePanel(p1) -- line: 12
    local DecorSell = p1.UI:Get("DecorSell")

    if DecorSell and DecorSell:IsOpened() then
        DecorSell:Close()
    end
end

function t1.InRange(p2) -- line: 19
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")
    local Hitbox = p2.Hitbox

    if not (HumanoidRootPart and Hitbox) then
        return false
    end

    return (HumanoidRootPart.Position - Hitbox.Position).Magnitude <= p2.Config.PondDecorConfig.SellRange
end

function t1.Start(p3, p4) -- line: 29
    p3:Stop()

    local Interactable = p4:FindFirstChild("Interactable")
    local v1 = Interactable and Interactable:FindFirstChild(p3.Config.PondDecorConfig.Bin)
    local Hitbox = v1 and v1:FindFirstChild("Hitbox")
    local ProximityAttachment = Hitbox and Hitbox:FindFirstChild("ProximityAttachment")

    if not ProximityAttachment then
        return
    end

    p3.Active = true
    p3.Hitbox = Hitbox
    p3.Proximity = p3.Modules.Interaction.Proximity.Create(function() -- line: 40
        -- upvalues: p3 (copy)
        p3.UI:Open("DecorSell")
    end, {
        ActionText = "Sell",
        ObjectText = "",
        MaxActivationDistance = 10,
        Parent = ProximityAttachment,
        HighlightParent = v1
    }) or false
    p3.Thread = task.spawn(function() -- line: 49
        -- upvalues: p3 (copy)
        while p3.Active do
            if not p3:InRange() then
                p3:ClosePanel()
            end

            task.wait(0.25)
        end
    end)
end

function t1.Stop(p5) -- line: 59
    p5.Active = false

    if p5.Thread then
        local cancel = task.cancel
        local Thread = p5.Thread

        pcall(cancel, Thread)
        p5.Thread = false
    end

    if p5.Proximity then
        p5.Proximity.Clear()
        p5.Proximity = false
    end

    p5.Hitbox = false
    p5:ClosePanel()
end

return t1
