-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local WaitFor = require(ReplicatedStorage.Shared.Utils.Common.WaitFor)
local t1 = {
    "Header",
    "Players",
    "Reward"
}

return {
    SetCollapsed = function(p1, p2, p3) -- SetCollapsed | line: 23
        -- upvalues: TweenService (copy)
        p1.Collapsed = p2

        local Button = p1.Button
        local v1

        if p2 then
            Button.Text = p1.Glyphs.Collapsed
            v1 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        else
            Button.Text = p1.Glyphs.Open
            v1 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end

        for _, v2 in ipairs(p1.Tweens) do
            v2:Cancel()
        end

        table.clear(p1.Tweens)

        for v3, v4 in pairs(p1.Homes) do
            local v5 = if p2 then v4 + UDim2.fromScale(1.25 * p1.Slide, 0) else v4

            if p3 then
                v3.Position = v5
            else
                local tween = TweenService:Create(v3, v1, {
                    Position = v5
                })

                table.insert(p1.Tweens, tween)
                tween:Play()
            end
        end
    end,
    SetShown = function(p4, p5, p6) -- SetShown | line: 49
        p4.Shown = p5

        local v6 = rawget(p4, "Held") == true

        p4:SetCollapsed(not p5 or v6, p6)
        p4.Button.Visible = p5 and not v6

        local Quests = p4.Controllers.Quests

        if Quests and Quests.SetPartyShown then
            Quests.PartyYield = p4.Yield
            Quests:SetPartyShown(p5)
        end
    end,
    SetHold = function(p7, p8) -- SetHold | line: 64
        if rawget(p7, "Touch") and rawget(p7, "Button") and rawget(p7, "Held") == true ~= p8 then
            p7.Held = p8

            if p7.Shown then
                p7:SetCollapsed(p8)
                p7.Button.Visible = not p8
            end
        end
    end,
    Toggle = function(p9) -- Toggle | line: 76
        if p9.Button then
            if p9.Touch then
                p9:SetShown(not p9.Shown and p9.Controllers.Social.Party:IsInParty())
            else
                p9:SetCollapsed(not p9.Collapsed)
            end
        end
    end,
    Init = function(p10) -- Init | line: 88
        -- upvalues: Players (copy), WaitFor (copy), t1 (copy)
        local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
        local Party = p10.Controllers.Social.Party
        local CardInfo = Party:GetCardInfo()
        local v7 = WaitFor.Path(PlayerGui, CardInfo.Path)
        local v8, v9, v10

        if v7 then
            v9 = v7:FindFirstChild("Collapse")

            if v9 and v9:IsA("TextButton") then
                p10.Slide = CardInfo.Slide
                v8 = CardInfo.Touch == true
                v10 = false
            else
                v10 = true
            end
        else
            v9 = v7
            v10 = true
        end

        if v10 then
            warn(string.format("[PartyCollapse] %s or its Collapse button is missing", table.concat(CardInfo.Path, ".")))

            return
        end

        p10.Touch = v8
        p10.Glyphs = if CardInfo.Slide > 0 then {
            Open = ">",
            Collapsed = "<"
        } else {
            Open = "<",
            Collapsed = ">"
        }
        p10.Tweens = {}
        p10.Homes = {}

        for _, v11 in ipairs(t1) do
            local v12 = v7:FindFirstChild(v11)

            if v12 and v12:IsA("GuiObject") then
                p10.Homes[v12] = v12.Position
            end
        end

        p10.Collapsed = false
        p10.Shown = false
        v9.Text = p10.Glyphs.Open

        if p10.Touch then
            p10.Button = v9
            p10:SetCollapsed(true, true)
            v9.Visible = false

            p10.Yield = function() -- line: 125
                -- upvalues: p10 (copy)
                if p10.Shown then
                    p10:SetShown(false)
                end
            end

            Party.Changed.Event:Connect(function() -- line: 132
                -- upvalues: p10 (copy), Party (copy)
                if p10.Shown and not Party:IsInParty() then
                    p10:SetShown(false, true)
                end
            end)
        end

        p10.Button = v9
        v9.MouseButton1Click:Connect(function() -- line: 140
            -- upvalues: p10 (copy)
            if p10.Touch then
                p10:SetShown(false)
            else
                p10:SetCollapsed(not p10.Collapsed)
            end
        end)
    end
}
