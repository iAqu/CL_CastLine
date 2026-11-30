-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Device = require(ReplicatedStorage.Shared.Modules.Interaction.Device)
local WaitFor = require(ReplicatedStorage.Shared.Utils.Common.WaitFor)
local CrewConfig = require(ReplicatedStorage.Shared.Config.CrewConfig)
local Animation = require(ReplicatedStorage.Shared.UI.Modules.Animation)
local t1 = {
    Slide = 1,
    Touch = true,
    Path = { "HUD_Clip", "Right", "PartyMobile" }
}
local t2 = {
    Slide = -1,
    Path = { "HUD", "Left", "PartyPC" }
}
local t3 = {
    SubModules = script:GetChildren(),
    Members = {},
    Invites = {},
    Changed = Instance.new("BindableEvent")
}

local function animateButton(p1) -- line: 32
    -- upvalues: Animation (copy)
    Animation:InitButton(p1)
    p1.Destroying:Once(function() -- line: 34
        -- upvalues: p1 (copy), Animation (copy)
        Animation:SetButtonNil(p1)
    end)
end

function t3.GetCardInfo(_) -- line: 39
    -- upvalues: Device (copy), t1 (copy), t2 (copy)
    if Device:Get() == "Mobile" then
        return t1
    end

    return t2
end

function t3.GetMembers(p3) -- line: 43
    return p3.Members
end

function t3.GetInvites(p4) -- line: 47
    return p4.Invites
end

function t3.InviteFrom(p5, p6) -- line: 51
    for _, v1 in ipairs(p5.Invites) do
        if v1.FromUserId == p6 then
            return true
        end
    end

    return false
end

function t3.SetInvites(p7, p8) -- line: 60
    p7.Invites = p8 or {}
    p7.Changed:Fire(p7.Members)
end

function t3.IsInParty(p9) -- line: 65
    return #p9.Members > 0
end

function t3.IsLeader(p10) -- line: 69
    -- upvalues: Players (copy)
    return p10:IsInParty() and rawget(p10, "Leader") == Players.LocalPlayer.UserId
end

function t3.Bonus(p11) -- line: 75
    local PartyConfig = p11.Config.PartyConfig
    local v2 = #p11.Members
    local v4 = math.max(v2 - 1, 0)
    local v5 = p11:CrewMultiplier()

    return v2, PartyConfig.MaxMembers, PartyConfig.XPPerMember * v4 * v5, PartyConfig.LuckPerMember * v4 * v5
end

function t3.CrewMultiplier(p12) -- line: 83
    -- upvalues: Players (copy), CrewConfig (copy)
    local LocalPlayer = Players.LocalPlayer
    local CrewTag = LocalPlayer:GetAttribute("CrewTag")
    local CrewLevel = LocalPlayer:GetAttribute("CrewLevel")
    local v6 = if type(CrewLevel) == "number" then CrewConfig.Levels[CrewLevel] else nil

    if CrewTag and v6 then
        for _, v7 in ipairs(p12.Members) do
            local v8 = v7.UserId ~= LocalPlayer.UserId and Players:GetPlayerByUserId(v7.UserId)

            if v8 and v8:GetAttribute("CrewTag") == CrewTag then
                return v6.Party
            end
        end
    end

    return 1
end

function t3.ToggleCard(p13) -- line: 101
    local Collapse = rawget(p13, "Collapse")

    if Collapse then
        Collapse:Toggle()
    end
end

function t3.HasMember(p14, p15) -- line: 108
    for _, v9 in ipairs(p14.Members) do
        if v9.UserId == p15 then
            return true
        end
    end

    return false
end

function t3.StatusLabel(p16, p17) -- line: 117
    local Statuses = p16.Config.PartyConfig.Statuses

    return Statuses[p17] or Statuses[p16.Config.PartyConfig.DefaultStatus]
end

function t3.ShowCatch(p18, p19, p20) -- line: 124
    -- upvalues: Exact (copy)
    local S06 = p18.Config.PolishConfig.S06
    local LastCatch = p20.LastCatch

    if S06.Enabled and type(LastCatch) == "table" and type(LastCatch.At) == "number" then
        local v10 = LastCatch.At + S06.Show - Exact()

        if not (v10 <= 0) then
            local v11 = p18.Content.Item.Fish.Items[LastCatch.Name]
            local Text, TextColor3 = p19.Text, p19.TextColor3
            local format = string.format
            local Format = S06.Format
            local v12 = string.upper((tostring(LastCatch.Rarity)))
            local UIName

            if v11 then
                UIName = v11.UIName

                if not UIName then
                    UIName = tostring(LastCatch.Name)
                end
            else
                UIName = tostring(LastCatch.Name)
            end

            p19.Text = format(Format, v12, UIName)
            p19.TextColor3 = S06.Tints[LastCatch.Rarity] or p18.Content.Colors:RarityToColor3(LastCatch.Rarity) or TextColor3
            task.delay(v10, function() -- line: 138
                -- upvalues: p19 (copy), Text (copy), TextColor3 (copy)
                if p19.Parent then
                    p19.Text = Text
                    p19.TextColor3 = TextColor3
                end
            end)
        end
    end
end

function t3.BuildRow(p21, p22, p23) -- line: 146
    -- upvalues: Players (copy), Animation (copy)
    local clone = p21.RowTemplate:Clone()

    clone.Name = "Member" .. p22.UserId
    clone.LayoutOrder = p23
    clone.Visible = true

    local Content = clone.Content

    Content.DisplayName.Text = p22.DisplayName
    Content.Status.Text = p21:StatusLabel(p22.Status)
    p21:ShowCatch(Content.Status, p22)
    Content.Headshot.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", (math.max(1, p22.UserId)))
    Content.Crown.Visible = p22.Leader == true

    local UserId2 = Players.LocalPlayer.UserId
    local v14 = p21:IsLeader() and p22.UserId ~= UserId2
    local v15 = not p21:IsLeader() and p22.UserId == UserId2

    Content.Close.Visible = v14 or v15

    if v14 then
        Content.Close.MouseButton1Click:Connect(function() -- line: 164
            -- upvalues: p21 (copy), p22 (copy)
            p21.Events.Client("Party"):Fire(true, "Kick", p22.UserId)
        end)
    elseif v15 then
        Content.Close.MouseButton1Click:Connect(function() -- line: 168
            -- upvalues: p21 (copy)
            p21.Events.Client("Party"):Fire(true, "Leave")
        end)
    end

    if v14 or v15 then
        local Close = Content.Close

        Animation:InitButton(Close)
        Close.Destroying:Once(function() -- line: 34
            -- upvalues: Close (copy), Animation (copy)
            Animation:SetButtonNil(Close)
        end)
    end

    clone.Parent = p21.RowTemplate.Parent
    table.insert(p21.Rows, clone)
end

function t3.Render(p24) -- line: 180
    if p24.Card then
        p24.Card.Visible = p24:IsInParty()

        for _, v16 in ipairs(p24.Rows) do
            v16:Destroy()
        end

        table.clear(p24.Rows)

        for v17, v18 in ipairs(p24.Members) do
            p24:BuildRow(v18, v17)
        end

        local v19, v20, v21, v22 = p24:Bonus()

        p24.Card.Header.Content.Title.Text = string.format("Party (%d/%d)", v19, v20)
        p24.Card.Reward.XP.Text = string.format("+%g%% XP", v21)
        p24.Card.Reward.Luck.Text = string.format("+%g%% Luck", v22)
        p24.InviteTile.Visible = p24:IsLeader() and v19 < v20
    end
end

function t3.Refresh(p25) -- line: 202
    local t4 = {}
    local PartyReplica = rawget(p25, "PartyReplica")

    if not (PartyReplica and PartyReplica:IsActive()) then
        p25.Leader = nil
    else
        local Leader = PartyReplica.Data.Leader

        p25.Leader = Leader

        for _, v23 in pairs(PartyReplica.Data.Members) do
            table.insert(t4, {
                UserId = v23.UserId,
                DisplayName = v23.Name,
                Status = v23.Status,
                Order = v23.Order,
                Leader = v23.UserId == Leader,
                LastCatch = v23.LastCatch
            })
        end

        table.sort(t4, function(p26, p27) -- line: 218
            return (p26.Order or 0) < (p27.Order or 0)
        end)
    end

    p25.Members = t4
    p25:Render()
    p25.Changed:Fire(t4)
end

function t3.Attach(p28, p29) -- line: 230
    p28.PartyReplica = p29
    p28.ReplicaConnection = p29:OnChange(function() -- line: 232
        -- upvalues: p28 (copy)
        p28:Refresh()
    end)
    p28:Refresh()
    task.spawn(function() -- line: 237
        -- upvalues: p28 (copy), p29 (copy)
        while true do
            if rawget(p28, "PartyReplica") == p29 then
                if p29:IsActive() then
                    task.wait(0.25)
                    continue
                end

                break
            end

            return
        end

        p28:Detach(p29)
    end)
end

function t3.Detach(p30, p31) -- line: 248
    if rawget(p30, "PartyReplica") ~= p31 then
        return
    end

    if p30.ReplicaConnection then
        p30.ReplicaConnection:Disconnect()
        p30.ReplicaConnection = nil
    end

    p30.PartyReplica = nil
    p30:Refresh()
end

function t3.WatchCrew(p32, p33) -- line: 260
    -- upvalues: Players (copy)
    for _, v24 in ipairs({ "CrewTag", "CrewLevel" }) do
        p33:GetAttributeChangedSignal(v24):Connect(function() -- line: 262
            -- upvalues: p32 (copy), p33 (copy), Players (copy)
            if p33 ~= Players.LocalPlayer and not p32:HasMember(p33.UserId) then
                return
            end

            p32:Render()
            p32.Changed:Fire(p32.Members)
        end)
    end
end

function t3.Init(p34) -- line: 271
    -- upvalues: Players (copy), WaitFor (copy), Animation (copy), t1 (copy), t2 (copy)
    p34:InitSubModules()

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local CardInfo = p34:GetCardInfo()
    local v25 = if CardInfo == t1 then t2 else t1
    local v26 = WaitFor.Path(PlayerGui, v25.Path)

    if v26 and v26:IsA("GuiObject") then
        v26.Visible = false
    end

    p34.Card = WaitFor.Path(PlayerGui, CardInfo.Path)

    if not p34.Card then
        warn(string.format("[Party] %s is missing -- card visibility is unmanaged", table.concat(CardInfo.Path, ".")))

        return
    end

    p34.Rows = {}

    local Content = p34.Card.Players.Content

    p34.RowTemplate = Content.Player2
    p34.RowTemplate.Visible = false
    Content.Player1.Visible = false

    local UIListLayout = Content:FindFirstChildOfClass("UIListLayout")

    if UIListLayout then
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    end

    p34.InviteTile = Content.Invite
    p34.InviteTile.LayoutOrder = 1000
    Content.Leave.LayoutOrder = 2000
    Content.Leave.Visible = true
    p34.InviteTile.ImageButton.MouseButton1Click:Connect(function() -- line: 305
        -- upvalues: p34 (copy)
        p34.UI:Open("PartyInvite")
    end)
    Content.Leave.ImageButton.MouseButton1Click:Connect(function() -- line: 308
        -- upvalues: p34 (copy)
        p34.Events.Client("Party"):Fire(true, "Leave")
    end)

    local ImageButton = p34.InviteTile.ImageButton

    Animation:InitButton(ImageButton)
    ImageButton.Destroying:Once(function() -- line: 34
        -- upvalues: ImageButton (copy), Animation (copy)
        Animation:SetButtonNil(ImageButton)
    end)

    local ImageButton2 = Content.Leave.ImageButton

    Animation:InitButton(ImageButton2)
    ImageButton2.Destroying:Once(function() -- line: 34
        -- upvalues: ImageButton2 (copy), Animation (copy)
        Animation:SetButtonNil(ImageButton2)
    end)

    local Replica = p34.Controllers.Replica

    Replica.RequestData()
    Replica.OnNew("Party", function(p35) -- line: 316
        -- upvalues: p34 (copy)
        p34:Attach(p35)
    end)

    for _, player in ipairs(Players:GetPlayers()) do
        p34:WatchCrew(player)
    end

    Players.PlayerAdded:Connect(function(p36) -- line: 323
        -- upvalues: p34 (copy)
        p34:WatchCrew(p36)
    end)
    p34:Render()
end

return t3
