-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {
    Proximity = false,
    Instance = false,
    Label = false,
    Action = false,
    GUID = false,
    Active = false,
    Thread = false,
    Resolve = function(p1) -- Resolve | line: 13
        -- upvalues: Players (copy)
        local v1 = p1.PlayerData:Get()
        local Character = Players.LocalPlayer.Character
        local Tool = Character and Character:FindFirstChildOfClass("Tool")
        local v2 = Tool and v1 and v1.Inventory and v1.Inventory[Tool.Name]

        if v2 and v2.Type == "Fish" then
            local v3 = v1.Pond or {}
            local n1 = 0

            for _, v4 in pairs(v3.Fish or {}) do
                if type(v4) == "table" then
                    n1 += 1
                end
            end

            return "AddFish", string.format("Add Fish (%d/%d)", n1, p1.Modules.Pond.Sim:CapacityOf(v3)), Tool.Name
        end

        if not v2 or v2.Type ~= "Food" then
            return "Menu", "Open Menu", nil
        end

        return "AddFood", "Add Food", Tool.Name
    end
}

function t1.Refresh(p2) -- line: 35
    if p2.Instance then
        if p2:AtHome() then
            local v5, v6, v7 = p2:Resolve()

            p2.Action = v5
            p2.GUID = v7 or false
            p2.Instance.ActionText = v6

            if p2.Label then
                p2.Label.Text = v6
            end
        else
            p2.Action = "View"
            p2.GUID = false
            p2.Instance.ActionText = "View Pond"

            if p2.Label then
                p2.Label.Text = "View Pond"
            end

            local PondShop = p2.UI:Get("PondShop")

            if PondShop and PondShop:IsOpened() then
                PondShop:Close()
            end
        end
    end
end

function t1.Start(p3, p4) -- line: 63
    p3:Stop()

    local Interactable = p4:FindFirstChild("Interactable")
    local Input = Interactable and Interactable:FindFirstChild("Input")
    local ProximityPart = Input and Input:FindFirstChild("ProximityPart")
    local Attachment = ProximityPart and ProximityPart:FindFirstChild("Attachment")

    if not Attachment then
        return
    end

    p3.Active = true

    local BillboardGui = Attachment:FindFirstChildOfClass("BillboardGui")

    p3.Label = BillboardGui and BillboardGui:FindFirstChild("TextLabel") or false
    p3.Proximity = p3.Modules.Interaction.Proximity.Create(function() -- line: 75
        -- upvalues: p3 (copy)
        if p3:AtHome() then
            if p3.Action == "AddFish" and p3.GUID then
                p3.Events.Client("Pond"):Fire(true, "AddFish", p3.GUID)
            elseif p3.Action ~= "AddFood" or not p3.GUID then
                p3.UI:Open("ManagePond")
            else
                p3.Events.Client("Pond"):Fire(true, "AddFood", p3.GUID)
            end
        else
            p3.UI:Open("ManagePond")
        end
    end, {
        ObjectText = "",
        MaxActivationDistance = 12,
        Parent = Attachment
    })
    p3.Instance = p3.Proximity and p3.Proximity.Instance or false
    p3:Refresh()
    p3.Thread = task.spawn(function() -- line: 94
        -- upvalues: p3 (copy)
        while p3.Active do
            p3:Refresh()
            task.wait(0.25)
        end
    end)
end

function t1.Stop(p5) -- line: 102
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

    p5.Instance = false

    if p5.Label and p5.Label.Parent then
        p5.Label.Text = ""
    end

    p5.Label = false
    p5.Action = false
    p5.GUID = false

    for _, v8 in ipairs({ "ManagePond", "PondShop" }) do
        local v9 = p5.UI:Get(v8)

        if v9 and v9:IsOpened() then
            v9:Close()
        end
    end
end

return t1
