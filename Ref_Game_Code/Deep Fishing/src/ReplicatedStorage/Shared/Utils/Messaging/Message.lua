-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("TextChatService")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

require(ReplicatedStorage.Shared.Vendors.TableUtil.DeepCopy)

local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local NotificationConfig = require(ReplicatedStorage.Shared.Config.NotificationConfig)
local Style = require(ReplicatedStorage.Shared.Utils.Messaging.Notification.Style)
local t1 = {
    mitex = ("<font color=\"#bf40bf\">%%s</font> %*"):format((utf8.char(57344))),
    katie = ("<font color=\"#FFC0CB\">%%s</font> %*"):format((utf8.char(57344))),
    jojo = ("<font color=\"#23f4ff\">%%s</font> %*"):format((utf8.char(57344))),
    jojocrafthp = ("<font color=\"#23f4ff\">%%s</font> %*"):format((utf8.char(57344)))
}
local t2 = {
    jojocrafthp = "JoJo"
}

local function getPlayerPrefix(p1, p2) -- line: 25
    -- upvalues: t1 (copy), t2 (copy)
    local v1, v2

    if p2 then
        v1 = string.lower(p2)
        v2 = t1[v1]
    end

    if p2 and v2 then
        return t1[v1], t2[v1] or p2
    end

    local v3, v4

    if p1 then
        local v5 = string.lower(p1)

        if t1[v5] then
            v3 = t1[v5]
            v4 = t2[v5] or p2 or p1

            return v3, v4
        end
    end

    return nil, nil
end

function fadeIn(p3) -- line: 43
    -- upvalues: TweenService (copy), NotificationConfig (copy)
    local v6 = TweenInfo.new(NotificationConfig.COMMAND_FADE_IN, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local BackgroundTransparency = p3.BackgroundTransparency

    p3.BackgroundTransparency = 1
    TweenService:Create(p3, v6, {
        BackgroundTransparency = BackgroundTransparency
    }):Play()
end

function fadeOut(p4) -- line: 50
    -- upvalues: TweenService (copy), NotificationConfig (copy)
    local v7 = TweenInfo.new(NotificationConfig.COMMAND_FADE_OUT, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

    TweenService:Create(p4, v7, {
        BackgroundTransparency = 1
    }):Play()

    for _, descendant in ipairs(p4:GetDescendants()) do
        if descendant:IsA("TextLabel") then
            TweenService:Create(descendant, v7, {
                TextTransparency = 1
            }):Play()
        elseif descendant:IsA("UIStroke") then
            TweenService:Create(descendant, v7, {
                Transparency = 1
            }):Play()
        end
    end

    task.wait(NotificationConfig.COMMAND_FADE_OUT)
    p4:Destroy()
end

function getAnnounces() -- line: 64
    -- upvalues: Players (copy)
    return Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Misc"):WaitForChild("Announces")
end

function getTemplate() -- line: 68
    return getAnnounces():WaitForChild("TemplateCommand")
end

function showText(p5, p6, p7, p8) -- line: 72
    -- upvalues: Sound (copy), NotificationConfig (copy), Style (copy)
    local v8 = Style.Tokenize(p7)

    for i = 1, Style.CountVisible(v8) do
        task.wait(NotificationConfig.COMMAND_TYPE_INTERVAL)

        if not p5.Parent then
            return
        end

        Style.Paint(p5, p6 .. Style.Reveal(v8, i, ""))

        if not p8.DisableSound and i % 3 == 0 then
            Sound.PlayRandomFromSoundGroup("Typing")
        end
    end
end

local function awaitReveal() -- line: 97
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
    local BoostReveal = PlayerGui and PlayerGui:FindFirstChild("BoostReveal")

    if not BoostReveal then
        return
    end

    local v9 = os.clock() + 0.5

    while os.clock() < v9 and BoostReveal:GetAttribute("Busy") ~= true do
        task.wait()
    end

    local v10 = os.clock() + 25

    while os.clock() < v10 and BoostReveal:GetAttribute("Busy") == true do
        task.wait(0.1)
    end
end

function sendMessage(p9) -- line: 113
    -- upvalues: NotificationConfig (copy), Style (copy), t1 (copy), t2 (copy), awaitReveal (copy)
    if p9.AfterReveal then
        awaitReveal()
    end

    local clone = getTemplate():Clone()

    clone.Name = "Message"
    clone.LayoutOrder = Style.NextOrder()

    local TextLabel = clone.TextLabel

    Style.Apply(TextLabel, p9)

    local ExecutorName, ExecutorDisplayName = p9.ExecutorName, p9.ExecutorDisplayName
    local v11, v12

    if ExecutorDisplayName then
        v11 = string.lower(ExecutorDisplayName)
        v12 = t1[v11]
    end

    local v13, v14

    if not ExecutorDisplayName or not v12 then
        local v15, v16

        if ExecutorName then
            v15 = string.lower(ExecutorName)
            v16 = t1[v15]
        end

        if ExecutorName and v16 then
            v13 = t1[v15]
            v14 = t2[v15] or ExecutorDisplayName or ExecutorName
        end
    else
        v13 = t1[v11]
        v14 = t2[v11] or ExecutorDisplayName
    end

    local v17 = if v13 then string.format(v13, v14) .. " " elseif p9.Name then p9.Name .. " " else ""
    local v18 = p9.Text or ""

    if p9.FormatText and p9.FormatHTMLColor then
        v18 ..= string.format(" <font color=\"%s\">%s</font>", p9.FormatHTMLColor, p9.FormatText)
    end

    local v19 = Style.Wrap(v18, p9)

    Style.Paint(TextLabel, v17)
    clone.Visible = true
    clone.Parent = getAnnounces()
    fadeIn(clone)
    showText(TextLabel, v17, v19, p9)
    task.wait(p9.Duration or NotificationConfig.COMMAND_DURATION)
    fadeOut(clone)
end

local BindableEvent = Instance.new("BindableEvent")

BindableEvent.Event:Connect(sendMessage)

local RemoteEvent = script:FindFirstChild("RemoteEvent")

if not RemoteEvent then
    repeat
        task.wait()
    until script:FindFirstChild("RemoteEvent")
end

if RunService:IsClient() then
    RemoteEvent.OnClientEvent:Connect(function(...) -- line: 156
        -- upvalues: BindableEvent (copy)
        BindableEvent:Fire(...)
    end)
end

return function(p10) -- line: 161
    -- upvalues: RunService (copy), BindableEvent (copy), RemoteEvent (copy)
    if not RunService:IsServer() then
        BindableEvent:Fire(p10)

        return
    end

    assert(p10.Player, "provide player when calling from server")
    RemoteEvent:FireClient(p10.Player, p10)
end
