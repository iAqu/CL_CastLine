-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local DeepCopy = require(ReplicatedStorage.Shared.Vendors.TableUtil.DeepCopy)
local t1 = {}
local t2 = {
    {
        Text = "📈 Invite your Friends for a boost!",
        Color = "rgb(82, 249, 249)"
    }
}
local t3 = {
    {
        Text = "👍 Enjoying the game? Don't forget to like it!",
        Color = "rgb(241, 207, 57)"
    },
    {
        Text = "🎁 Join our group for exclusive FREE rewards!",
        Color = "rgb(254, 190, 0)"
    }
}
local v1

local function CloseChatOnLoad() -- line: 37
    -- upvalues: TextChatService (copy), StarterGui (copy)
    local v2 = os.clock() + 10

    while os.clock() < v2 do
        local function v3() -- line: 40
            -- upvalues: StarterGui (copy)
            StarterGui:SetCore("ChatActive", false)
        end

        if pcall(v3) then
            break
        end

        task.wait(0.25)
    end

    task.wait(1)

    local ChatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

    if not (ChatInputBarConfiguration and ChatInputBarConfiguration.IsFocused) then
        local function v4() -- line: 52
            -- upvalues: StarterGui (copy)
            StarterGui:SetCore("ChatActive", false)
        end

        pcall(v4)
    end
end

local function GetMessage(p1) -- line: 55
    -- upvalues: DeepCopy (copy), v1 (ref)
    if #p1 == 0 then
        return false
    end

    if #p1 == 1 then
        return p1[1]
    end

    local v5

    repeat
        task.wait()
        v5 = p1[math.random(1, #p1)]
    until v5 ~= v1

    v1 = v5

    return DeepCopy(v5)
end

function t1.Display(_, p3) -- line: 88
    -- upvalues: TextChatService (copy)
    if p3 and p3.Text then
        local RBXSystem = TextChatService:WaitForChild("TextChannels"):WaitForChild("RBXSystem")
        local v6 = p3.Color or "rgb(255, 255, 255)"
        local v7 = string.format("<font color=\"%s\">%s</font>", v6, p3.Text)

        if p3.serverPrefix then
            v7 = string.format("[SERVER]: <font color=\"%s\">%s</font>", v6, p3.Text)
        end

        if p3.announcementPrefix or p3.IsAnnouncement then
            v7 = string.format("[🚩Announcement]: <font color=\"%s\">%s</font>", v6, p3.Text)
        end

        if p3.catchPrefix then
            v7 = string.format("<font color=\"%s\">[🎣 CATCH]</font>: <font color=\"%s\">%s</font>", "rgb(255, 145, 40)", v6, p3.Text)
        end

        if p3.goalPrefix then
            v7 = string.format("<font color=\"%s\">[⭐ GOAL]</font>: <font color=\"%s\">%s</font>", "rgb(255, 215, 60)", v6, p3.Text)
        end

        if p3.giftPrefix then
            v7 = string.format("<font color=\"%s\">[🎁 GIFT]</font>: <font color=\"%s\">%s</font>", "rgb(255, 120, 190)", v6, p3.Text)
        end

        if p3.globalPrefix then
            v7 = string.format("<font color=\"%s\">[🌍 GLOBAL]</font>: <font color=\"%s\">%s</font>", "rgb(90, 220, 255)", v6, p3.Text)
        end

        if p3.hatchPrefix then
            v7 = string.format("<font color=\"%s\">[🥚 HATCH]</font>: <font color=\"%s\">%s</font>", "rgb(120, 230, 160)", v6, p3.Text)
        end

        ((p3.catchPrefix or p3.globalPrefix or p3.hatchPrefix) and TextChatService.TextChannels:WaitForChild("Catches", 10) or RBXSystem):DisplaySystemMessage(v7)
    end
end

local function BlankBubble() -- line: 170
    local BubbleChatMessageProperties = Instance.new("BubbleChatMessageProperties")

    BubbleChatMessageProperties.Text = "<font transparency=\"1\">.</font>"
    BubbleChatMessageProperties.TextSize = 1
    BubbleChatMessageProperties.BackgroundTransparency = 1

    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.BackgroundTransparency = 1
    ImageLabel.ImageTransparency = 1
    ImageLabel.Parent = BubbleChatMessageProperties

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Transparency = NumberSequence.new(1)
    UIGradient.Parent = BubbleChatMessageProperties
    Instance.new("UIPadding").Parent = BubbleChatMessageProperties

    return BubbleChatMessageProperties
end

function t1.Init(p4) -- line: 191
    -- upvalues: Players (copy), TextChatService (copy), ReplicatedStorage (copy), DeepCopy (copy), t2 (copy), t3 (copy), CloseChatOnLoad (copy), GetMessage (copy), BlankBubble (copy)
    task.spawn(CloseChatOnLoad)
    ReplicatedStorage.Events.BindableEvents.Chat.Event:Connect(function(p5) -- line: 194
        -- upvalues: p4 (copy)
        p4:Display(p5)
    end)

    if not workspace:HasTag("FirstSystemMessage") then
        workspace:AddTag("FirstSystemMessage")

        for _, v8 in pairs(t2) do
            local v9 = DeepCopy(v8)

            v9.serverPrefix = true
            p4:Display(v9)
        end
    end

    task.spawn(function() -- line: 207
        -- upvalues: p4 (copy), t3 (copy), GetMessage (copy)
        while true do
            task.wait(1800)

            local v10 = GetMessage(t3)

            if v10 then
                v10.serverPrefix = true
                p4:Display(v10)
            end
        end
    end)

    TextChatService.OnIncomingMessage = function(p6) -- line: 218
        -- upvalues: p4 (copy), Players (copy)
        local TextChatMessageProperties = Instance.new("TextChatMessageProperties")
        local v11

        if p6.TextSource then
            local PlayerByUserId = Players:GetPlayerByUserId(p6.TextSource.UserId)

            if not PlayerByUserId then
                return
            end

            local TitleConfig = p4.Config.TitleConfig
            local v12 = TitleConfig.Get(PlayerByUserId:GetAttribute("Role"))
            local v13 = TitleConfig.Get(PlayerByUserId:GetAttribute("Title"))

            v11 = if v12 then "" .. string.format("<font color='%s'>[%s]</font> ", TitleConfig.Hex(v12), TitleConfig.Display(v12)) else ""

            if v13 then
                v11 ..= string.format("<font color='%s'>[%s]</font> ", TitleConfig.Hex(v13), TitleConfig.Display(v13, PlayerByUserId:GetAttribute("TitleRank")))
            end

            local v14 = v12 and TitleConfig.ChatHex(v12) or v13 and TitleConfig.ChatHex(v13)

            if v14 then
                TextChatMessageProperties.Text = string.format("<font color='%s'>%s</font>", v14, p6.Text)
            end
        else
            v11 = ""
        end

        TextChatMessageProperties.PrefixText = v11 .. p6.PrefixText

        return TextChatMessageProperties
    end

    TextChatService.OnBubbleAdded = function(p7) -- line: 260
        -- upvalues: p4 (copy), Players (copy), TextChatService (copy), BlankBubble (copy)
        local TextSource = p7.TextSource

        if not TextSource then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(TextSource.UserId)

        if not PlayerByUserId then
            return nil
        end

        if not p4.Controllers.Islands:SharesWorld(PlayerByUserId) then
            return (BlankBubble())
        end

        local v15 = string.gsub(string.gsub(p7.Text, "<font[^>]*>", ""), "</font>", "")
        local BubbleChatMessageProperties = Instance.new("BubbleChatMessageProperties")

        if v15 ~= "" then
            BubbleChatMessageProperties.Text = v15
        end

        local BubbleChatConfiguration = TextChatService:FindFirstChildOfClass("BubbleChatConfiguration")

        if BubbleChatConfiguration then
            BubbleChatMessageProperties.TextColor3 = BubbleChatConfiguration.TextColor3
        else
            BubbleChatMessageProperties.TextColor3 = Color3.new(0, 0, 0)
        end

        return BubbleChatMessageProperties
    end
end

return t1
