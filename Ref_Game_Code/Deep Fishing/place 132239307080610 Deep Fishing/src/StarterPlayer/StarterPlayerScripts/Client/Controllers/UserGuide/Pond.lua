-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function action(p1) -- line: 14
    return string.format("<font color=\"%s\">%s</font>", "#FFC800", p1)
end

local t2 = {
    {
        Target = "Input",
        Text = "Equip a " .. action("Fish") .. " from your backpack"
    },
    {
        Target = "Input",
        Text = "Add your fish to the " .. action("Pond")
    },
    {
        Target = "PondShop",
        Text = "Buy " .. action("Food") .. " from the Merchant"
    },
    {
        Target = "Input",
        Text = action("Feed") .. " your pond"
    },
    {
        Target = "Collect",
        Text = action("Collect") .. " your earnings"
    }
}
local v1 = "Catch a fish first, then come back with " .. action("Teleport")
local v2 = action("Guide complete!") .. " Keep your pond fed and it pays while you fish"

local function inventoryHas(p2, p3) -- line: 29
    for _, v3 in pairs(p2.Inventory or {}) do
        if type(v3) == "table" and v3.Type == p3 then
            return true
        end
    end

    return false
end

function t1.PondFishCount(_, p5) -- line: 38
    local n1 = 0

    for _, v4 in pairs(p5.Pond and p5.Pond.Fish or {}) do
        if type(v4) == "table" then
            n1 += 1
        end
    end

    return n1
end

function t1.StepDone(p6, p7, p8) -- line: 48
    -- upvalues: inventoryHas (copy)
    if p7 == 1 then
        local v5 = p6:HeldItem(p8)

        if v5 == nil or v5.Type ~= "Fish" then
            return p6:PondFishCount(p8) > 0
        end

        return true
    end

    if p7 == 2 then
        return p6:PondFishCount(p8) > 0
    end

    if p7 == 3 then
        return inventoryHas(p8, "Food") or (p8.Pond and p8.Pond.Stock or 0) > 0
    end

    if p7 == 4 then
        return (p8.Pond and p8.Pond.Stock or 0) > 0
    end

    if p7 == 5 then
        return p6.Collected == true
    end

    return false
end

function t1.TargetPosition(p9, p10) -- line: 64
    local v6 = p9.Modules.World.WorldFolder.Get()
    local Interactable = v6 and v6:FindFirstChild("Interactable")
    local v7 = Interactable and Interactable:FindFirstChild(p10)

    if v7 then
        local v8 = v7:FindFirstChild("BeamAnchor", true)

        if v8 and v8:IsA("Attachment") then
            return v8.WorldPosition
        end

        if v7:IsA("BasePart") then
            return v7.Position
        end

        if v7:IsA("Model") then
            return v7:GetPivot().Position
        end
    end

    return nil
end

function t1.FirstShopCard(p11) -- line: 85
    local PondShop = p11.UI:Get("PondShop")

    if PondShop and PondShop.Cards and PondShop:IsOpened() then
        for _, v9 in pairs(PondShop.Cards) do
            if v9.LayoutOrder == 1 then
                return v9.Content
            end
        end

        return nil
    end

    return nil
end

function t1.Report(p12, p13) -- line: 98
    if p12.Reported == p13 and os.clock() - p12.ReportedAt < 3 then
        return
    end

    p12.Reported = p13
    p12.ReportedAt = os.clock()
    p12.Events.Client("PondGuide"):Fire(true, "Step", p13)
end

function t1.InPond(p14, p15) -- line: 107
    local Pond = p14.Config.WorldsConfig.Get("Pond")

    if Pond ~= nil and p15.World == Pond.UIName then
        local Islands = p14.Controllers.Islands
        local v10 = not Islands or Islands:AtHome()

        return v10
    end

    return false
end

function t1.Active(p16, p17) -- line: 116
    if not p16:InPond(p17) then
        return false
    end

    if (p17.PondGuide or -1) < 100 then
        return true
    end

    return p16.WasRunning
end

function t1.Update(p18, p19) -- line: 123
    -- upvalues: t2 (copy), v1 (copy), v2 (copy), inventoryHas (copy)
    local v11 = p19.PondGuide or -1

    if v11 >= 100 then
        p18.WasRunning = false
        p18.Step = nil
        p18:Clear()
        p18:Celebrate(v2, 6)
    elseif v11 < 1 then
        p18:Report(1)
    else
        local v13 = math.clamp(v11, 1, #t2)

        p18.Step = v13
        p18.WasRunning = true

        if p18:StepDone(v13, p19) then
            p18:Report(v13 + 1)
        end

        local Fish = inventoryHas(p19, "Fish")
        local Target = t2[v13].Target
        local v14 = if v13 ~= 1 or Fish then p18:TargetPosition(Target) else nil

        if v14 then
            p18:PathTo("Pond", v14, true)
        else
            p18:ClearPath("Pond")
        end

        if v13 == 1 and not Fish and p18:PondFishCount(p19) == 0 then
            p18:Pulse("PondGuideLeave", function() -- line: 157
                -- upvalues: p18 (copy)
                return p18:TeleportButton()
            end)
        else
            p18:StopPulse("PondGuideLeave")
        end

        if v13 ~= 3 or not p18:FirstShopCard() then
            p18:ClearSpotlight()
        else
            p18:Spotlight("PondShopCard", function() -- line: 165
                -- upvalues: p18 (copy)
                return p18:FirstShopCard()
            end, {
                Arrow = true,
                Fit = true
            })
        end

        p18:SetBanner(if v13 ~= 1 or Fish then t2[v13].Text else v1, v13)
    end
end

function t1.Init(p20) -- line: 176
    p20.Collected = false
    p20.Reported = nil
    p20.ReportedAt = 0
    p20.Step = nil
    p20.WasRunning = false
    p20.Events.Client("Pond"):Connect(function(p21) -- line: 183
        -- upvalues: p20 (copy)
        if p21 == "Collected" and p20.Step == 5 then
            p20.Collected = true
        end
    end)
end

return t1
