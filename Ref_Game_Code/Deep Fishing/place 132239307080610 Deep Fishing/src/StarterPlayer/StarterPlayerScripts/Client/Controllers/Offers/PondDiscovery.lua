-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local t1 = {}

local function subject(p1) -- line: 26
    return string.format("<font color=\"%s\">%s</font>", "#FFC800", p1)
end

local function money(p2) -- line: 30
    return string.format("<font color=\"%s\">%s</font>", "#78EB78", p2)
end

function t1.TeleportButton(p3) -- line: 36
    local Header = p3.UI:Get("Header")

    for _, v1 in ipairs(Header and Header.Bars or {}) do
        local Teleport = v1.Content:FindFirstChild("Teleport")

        if v1.Frame.Visible and Teleport and Teleport:IsA("GuiObject") then
            return Teleport
        end
    end

    return nil
end

function t1.Panels(_) -- line: 47
    -- upvalues: Players (copy)
    return Players.LocalPlayer.PlayerGui:FindFirstChild("Interfaces")
end

function t1.IsPanel(p5, p6) -- line: 51
    local v2 = p5:Panels()

    if p6 == nil or v2 == nil then
        return false
    end

    return v2:FindFirstChild(p6) ~= nil
end

function t1.AnyPanelOpen(p7) -- line: 56
    local v3 = p7:Panels()

    for _, v4 in ipairs(v3 and v3:GetChildren() or {}) do
        if v4:IsA("GuiObject") and v4.Visible then
            return true
        end
    end

    return false
end

function t1.Eligible(p8) -- line: 66
    local v5 = p8.PlayerData:Get()

    if not v5 or v5.PondSeen or (v5.Tutorial or 0) < 100 then
        return false
    end

    local Pond = p8.Config.WorldsConfig.Get("Pond")

    if not Pond or (v5.Level or 1) < Pond.RequiredLevel or (v5.Cash or 0) < (Pond.UnlockPrice or 0) then
        return false
    end

    return not ((v5.UnlockedWorlds or {}).Pond or v5.World == Pond.UIName)
end

function t1.Play(p9) -- line: 94
    -- upvalues: subject (copy)
    local Pond = p9.Config.WorldsConfig.Get("Pond")
    local v6 = Pond.DisplayName or Pond.UIName
    local Notification = p9.Utils.Messaging.Notification
    local t2 = {
        Duration = 6
    }
    local format = string.format
    local v7 = string.format("<font color=\"%s\">%s</font>", "#FFC800", v6)
    local v8 = p9.Vendors.MoneyLib.HandleMoney(Pond.UnlockPrice or 0)

    t2.Text = format("Unlock the %s for %s in %s", v7, string.format("<font color=\"%s\">%s</font>", "#78EB78", v8), subject("Teleport"))
    Notification(t2)

    local function v9() -- line: 110
        -- upvalues: p9 (copy)
        return p9:TeleportButton()
    end

    local UserGuide = p9.Controllers.UserGuide

    UserGuide:Spotlight("PondDiscoveryTeleport", v9, {})
    p9._cardPending = true
    p9:ArmDismiss(UserGuide)
    p9.Events.Client("PondGuide"):Fire(true, "Seen")
end

function t1.Dismiss(p10, p11, p12) -- line: 127
    if p10._dismissed then
        return
    end

    p10._dismissed = true
    p11:ClearSpotlight(if p12 then 0.5 else nil)

    local Moments = rawget(p10.Controllers, "Moments")

    if Moments then
        Moments:GuideEnded("Pond")
    end
end

function t1.PondCard(p13) -- line: 139
    local Teleport = p13.UI:Get("Teleport")

    if Teleport and Teleport:IsOpened() then
        for _, v10 in ipairs(Teleport:Cards()) do
            if v10.Name == "Pond" and v10:IsA("GuiObject") then
                return v10
            end
        end

        local Pond = Teleport:OtherButton("Pond")

        return if Pond and Pond:IsA("GuiObject") then Pond else nil
    end

    return nil
end

function t1.ShowCard(p14, p15) -- line: 159
    if p14._cardPending then
        local v11 = p14.PlayerData:Get()

        if (v11 and v11.UnlockedWorlds or {}).Pond then
            p14._cardPending = false
        elseif p14:PondCard() then
            p14._cardPending = false
            p15:Spotlight("PondDiscoveryCard", function() -- line: 173
                -- upvalues: p14 (copy)
                return p14:PondCard()
            end, {
                Fit = true
            })

            local v12 = false
            local connection

            local function finish() -- line: 179
                -- upvalues: p15 (copy), v12 (ref), connection (ref)
                if v12 then
                    return
                end

                v12 = true
                connection:Disconnect()
                p15:ClearSpotlight(0.5)
            end

            connection = p14.UI.OnFrameOpened.Event:Connect(function(p16) -- line: 187
                -- upvalues: p15 (copy), v12 (ref), connection (ref)
                if p16 == "Teleport" or v12 then
                    return
                end

                v12 = true
                connection:Disconnect()
                p15:ClearSpotlight(0.5)
            end)
            task.delay(5, finish)
        end
    end
end

function t1.ArmDismiss(p17, p18) -- line: 195
    local OnFrameOpened = p17.UI.OnFrameOpened

    if OnFrameOpened then
        p17._openedConnection = OnFrameOpened.Event:Connect(function(p19) -- line: 198
            -- upvalues: p17 (copy), p18 (copy)
            if not p17:IsPanel(p19) then
                return
            end

            p17:Dismiss(p18, false)

            if p19 == "Teleport" then
                task.defer(function() -- line: 205
                    -- upvalues: p17 (copy), p18 (copy)
                    p17:ShowCard(p18)
                end)
            end

            if not p17._cardPending and p17._openedConnection then
                p17._openedConnection:Disconnect()
                p17._openedConnection = nil
            end
        end)
    end

    task.delay(5, function() -- line: 216
        -- upvalues: p17 (copy), p18 (copy)
        p17:Dismiss(p18, true)
    end)
end

function t1.ReturnEligible(p20) -- line: 225
    local v13 = p20.PlayerData:Get()
    local Pond = p20.Config.WorldsConfig.Get("Pond")

    if v13 and Pond then
        if not (v13.UnlockedWorlds or {}).Pond or v13.World == Pond.UIName or (v13.PondGuide or -1) >= 3 or next(v13.Pond and v13.Pond.Fish or {}) ~= nil then
            return false
        end

        for _, v14 in pairs(v13.Inventory or {}) do
            if type(v14) == "table" and v14.Type == "Fish" then
                return true
            end
        end

        return false
    end

    return false
end

function t1.UpdateReturn(p21) -- line: 245
    -- upvalues: subject (copy)
    if p21._returnNotified or not p21:ReturnEligible() then
        return
    end

    local ThrowCinematic = p21.Controllers.ThrowCinematic

    if not (ThrowCinematic and ThrowCinematic.Active) and p21:TeleportButton() then
        p21._returnNotified = true

        local Pond = p21.Config.WorldsConfig.Get("Pond")
        local Notification = p21.Utils.Messaging.Notification
        local t3 = {
            Duration = 6
        }
        local format = string.format
        local v15 = Pond.DisplayName or Pond.UIName

        t3.Text = format("Your %s is empty! Use %s to bring a fish", string.format("<font color=\"%s\">%s</font>", "#FFC800", v15), subject("Teleport"))
        Notification(t3)
    end
end

function t1.Update(p22) -- line: 270
    -- upvalues: Players (copy)
    p22:UpdateReturn()

    if not p22._played and p22:Eligible() and Players.LocalPlayer:GetAttribute("IntroCameraDone") then
        p22._introDoneAt = p22._introDoneAt or os.clock()

        if not (os.clock() - p22._introDoneAt < 3) then
            local ThrowCinematic = p22.Controllers.ThrowCinematic

            if not (ThrowCinematic and ThrowCinematic.Active) and not p22:AnyPanelOpen() and p22:TeleportButton() then
                local Moments = rawget(p22.Controllers, "Moments")

                if Moments == nil or not Moments:IsCalm() then
                    p22._played = true
                    p22:Play()
                end
            end
        end
    end
end

function t1.Init(p23) -- line: 311
    -- upvalues: RunService (copy)
    p23._played = false
    p23._dismissed = false
    p23._openedConnection = nil
    p23._returnNotified = false
    p23._cardPending = false
    p23._introDoneAt = false

    local n1 = 0

    RunService.Heartbeat:Connect(function(p24) -- line: 320
        -- upvalues: p23 (copy), n1 (ref)
        n1 += p24

        if not (n1 < 0.5) then
            n1 = 0
            p23:Update()
        end
    end)
end

return t1
