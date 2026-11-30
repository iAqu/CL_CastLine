-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local UserInputService = game:GetService("UserInputService")
local t1 = {
    Afk = false,
    Transit = false,
    OpenFrame = nil,
    SellDialogOpen = function(_) -- SellDialogOpen | line: 15
        -- upvalues: CollectionService (copy)
        for _, v1 in ipairs(CollectionService:GetTagged("NPC_Sell")) do
            local Head = v1:FindFirstChild("Head")
            local Header = Head and Head:FindFirstChild("Header")

            if Header and Header:IsA("BillboardGui") and Header.Enabled then
                return true
            end
        end

        return false
    end
}

function t1.Compute(p2) -- line: 26
    if p2.Controllers.ThrowCinematic.Active then
        return "Fishing"
    end

    if p2:SellDialogOpen() then
        return "Selling"
    end

    if p2.OpenFrame == "Baits" then
        return "Baits"
    end

    if p2.OpenFrame == "Rods" then
        return "Rods"
    end

    if p2.OpenFrame == "Upgrades" then
        return "Upgrading"
    end

    if p2.OpenFrame == "Shop" then
        return "Shopping"
    end

    if p2.OpenFrame == "Settings" then
        return "Settings"
    end

    if p2.OpenFrame == "Teleport" or p2.Transit then
        return "Traveling"
    end

    if p2.Afk then
        return "AFK"
    end

    return "Wandering"
end

function t1.Init(p3) -- line: 57
    -- upvalues: Players (copy), UserInputService (copy)
    local v2 = os.clock() + 10

    while os.clock() < v2 and not p3.UI.OnFrameOpened do
        task.wait(0.1)
    end

    if p3.UI.OnFrameOpened then
        p3.UI.OnFrameOpened.Event:Connect(function(p4) -- line: 63
            -- upvalues: p3 (copy)
            p3.OpenFrame = p4
        end)
    end

    Players.LocalPlayer.Idled:Connect(function() -- line: 68
        -- upvalues: p3 (copy)
        p3.Afk = true
    end)

    local function wake() -- line: 71
        -- upvalues: p3 (copy)
        if p3.Afk then
            p3.Afk = false
        end
    end

    UserInputService.InputBegan:Connect(wake)
    UserInputService.InputChanged:Connect(wake)
    p3.Controllers.Islands:OnWorldChanged(function(p5, _, p7) -- line: 79
        -- upvalues: p3 (copy), Players (copy)
        if p5 == Players.LocalPlayer and p7 ~= nil then
            p3.Transit = true
            task.delay(15, function() -- line: 84
                -- upvalues: p3 (copy)
                p3.Transit = false
            end)
        end
    end)
    p3.Controllers.Map:OnWorldReady(function() -- line: 88
        -- upvalues: p3 (copy)
        p3.Transit = false
    end)
    task.spawn(function() -- line: 92
        -- upvalues: p3 (copy)
        while true do
            local v3 = p3:Compute()

            if v3 ~= p3.LastSent then
                p3.LastSent = v3
                p3.Events.Client("Party"):Fire(true, "Status", v3)
            end

            task.wait(1)
        end
    end)
end

return t1
