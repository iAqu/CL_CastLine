-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local SocialService = game:GetService("SocialService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")

return {
    FriendsHere = {},
    GetFriend = function(_) -- GetFriend | line: 24
        -- upvalues: Players (copy)
        local t2 = {}
        local GetFriendsOnlineAsync = Players.LocalPlayer.GetFriendsOnlineAsync
        local LocalPlayer = Players.LocalPlayer
        local ok, result = pcall(GetFriendsOnlineAsync, LocalPlayer, 50)

        if ok then
            for _, v1 in result do
                if v1.PlaceId ~= game.PlaceId then
                    table.insert(t2, v1)
                end
            end

            if next(t2) then
                return t2[math.random(1, #t2)]
            end
        end

        return nil
    end,
    IsFriend = function(_, p3) -- IsFriend | line: 42
        -- upvalues: Players (copy)
        local IsFriendsWith = Players.LocalPlayer.IsFriendsWith
        local LocalPlayer = Players.LocalPlayer
        local UserId = p3.UserId
        local ok, result = pcall(IsFriendsWith, LocalPlayer, UserId)

        return ok and result == true
    end,
    FriendJoined = function(p4, p5) -- FriendJoined | line: 47
        -- upvalues: Players (copy)
        local S05 = p4.Config.PolishConfig.S05

        if S05.Enabled and p5 ~= Players.LocalPlayer and p4:IsFriend(p5) and p5.Parent then
            local n1 = 0

            for _ in pairs(p4.FriendsHere) do
                n1 += 1
            end

            p4.FriendsHere[p5] = true

            local v2 = if n1 < 4 then string.format(S05.BonusFormat, p5.DisplayName, 10) else string.format(S05.PlainFormat, p5.DisplayName)

            p4.Utils.Messaging.Notification({
                Style = "Reward",
                Text = v2,
                Duration = S05.Duration
            })
        end
    end,
    WatchJoins = function(p6) -- WatchJoins | line: 67
        -- upvalues: Players (copy)
        if p6.Config.PolishConfig.S05.Enabled then
            Players.PlayerAdded:Connect(function(p7) -- line: 71
                -- upvalues: p6 (copy)
                p6:FriendJoined(p7)
            end)
            Players.PlayerRemoving:Connect(function(p8) -- line: 74
                -- upvalues: p6 (copy)
                p6.FriendsHere[p8] = nil
            end)

            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= Players.LocalPlayer and p6:IsFriend(player) then
                    p6.FriendsHere[player] = true
                end
            end
        end
    end,
    WaitForTurn = function(p9) -- WaitForTurn | line: 84
        task.wait(300)

        local Moments = rawget(p9.Controllers, "Moments")

        if Moments and Moments:IsCalm() then
            local MomentsConfig = p9.Config.MomentsConfig

            while true do
                if Moments:SessionTime() < MomentsConfig.FRIEND_SESSION then
                    task.wait(5)
                    continue
                end

                if Moments:TotalPlayed() < MomentsConfig.FRIEND_TOTAL then
                    task.wait(5)
                    continue
                end

                break
            end
        end
    end,
    Init = function(p10) -- Init | line: 96
        -- upvalues: SocialService (copy), Players (copy), StarterGui (copy), RunService (copy)
        task.spawn(p10.WatchJoins, p10)

        if RunService:IsStudio() or game.PlaceId == p10.Config.PlaceIds.Tester.Place then
            return
        end

        p10:WaitForTurn()

        local Friend = p10:GetFriend()

        if not Friend then
            return
        end

        local function v3() -- line: 109
            -- upvalues: Players (copy)
            return game:GetService("SocialService"):CanSendGameInviteAsync(Players.LocalPlayer)
        end

        local ok, result = pcall(v3)

        if ok and result then
            local BindableFunction = Instance.new("BindableFunction")

            BindableFunction.OnInvoke = function(p11) -- line: 118
                -- upvalues: Friend (copy), BindableFunction (copy), SocialService (copy), Players (copy)
                if p11 ~= "Invite" then
                    return
                end

                local ExperienceInviteOptions = Instance.new("ExperienceInviteOptions")

                ExperienceInviteOptions.InviteMessageId = "3451f4d9-86e4-ad4c-82f7-b3e5a2bd39f3"
                ExperienceInviteOptions.InviteUser = Friend.VisitorId
                ExperienceInviteOptions.PromptMessage = string.format("Ask %s to join your game!", Friend.DisplayName)
                SocialService:PromptGameInvite(Players.LocalPlayer, ExperienceInviteOptions)
                task.delay(12, function() -- line: 130
                    -- upvalues: BindableFunction (copy)
                    BindableFunction:Destroy()
                end)
            end

            local function send() -- line: 136
                -- upvalues: p10 (copy), Friend (copy), BindableFunction (copy), StarterGui (copy)
                local SetCore = StarterGui.SetCore
                local t3 = {
                    Text = "They want to play!",
                    Duration = 10,
                    Button1 = "Invite",
                    Button2 = "Ignore",
                    Title = string.format("Your friend %s", Friend.DisplayName),
                    Icon = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", Friend.VisitorId),
                    Callback = BindableFunction
                }
                local ok, result = pcall(SetCore, StarterGui, "SendNotification", t3)

                if ok then
                    p10.Modules.Sound.Play("Notification2")
                else
                    warn("Failed to set core gui", result)
                end

                return ok
            end

            local Moments = rawget(p10.Controllers, "Moments")

            if not (Moments and Moments:IsCalm()) then
                send()
            else
                Moments:Request("FriendInvite", send)
            end
        end
    end
}
