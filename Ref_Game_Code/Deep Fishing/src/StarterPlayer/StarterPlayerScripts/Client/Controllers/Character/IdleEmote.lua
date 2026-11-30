-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local IdleRejoin = require(ReplicatedStorage.Shared.Events.IdleRejoin)
local t2 = {
    [Enum.HumanoidStateType.Running] = true,
    [Enum.HumanoidStateType.RunningNoPhysics] = true
}

return {
    GetEmoteTrack = function(p1, p2, p3) -- GetEmoteTrack | line: 18
        if p2 ~= p1.EmoteAnimator then
            p1.EmoteAnimator = p2
            p1.EmoteTracks = {}
        end

        local v1 = p1.EmoteTracks[p3]

        if v1 then
            return v1
        end

        local Animation = Instance.new("Animation")

        Animation.AnimationId = p3

        local track = p2:LoadAnimation(Animation)

        track.Priority = Enum.AnimationPriority.Action
        track.Looped = false
        p1.EmoteTracks[p3] = track

        return track
    end,
    CanEmote = function(p4, p5) -- CanEmote | line: 38
        -- upvalues: HideAll (copy), t2 (copy)
        local Fishing = p4.Controllers.Fishing

        return p5:IsDescendantOf(workspace) and t2[p5:GetState()] == true and p5.MoveDirection.Magnitude == 0 and Fishing:IsRodHeld() and not Fishing:IsCasting() and not Fishing.AutoFishing.On and not HideAll.IsPushed()
    end,
    StopEmote = function(p6) -- StopEmote | line: 49
        if p6.EmoteWatch then
            p6.EmoteWatch:Disconnect()
            p6.EmoteWatch = nil
        end

        if p6.EmoteTrack then
            p6.EmoteTrack:Stop(0.3)
            p6.EmoteTrack = nil
        end
    end,
    PlayEmote = function(p7, p8, p9) -- PlayEmote | line: 61
        -- upvalues: RunService (copy), IdleRejoin (copy)
        local Emotes = p7.Config.IdleEmoteConfig.Emotes
        local EmoteTrack = p7:GetEmoteTrack(p9, Emotes[math.random(#Emotes)].Id)
        local LastInput = IdleRejoin.LastInput

        EmoteTrack:Play(0.3, 1, p7.Config.IdleEmoteConfig.Speed)
        p7.EmoteTrack = EmoteTrack
        p7.EmoteWatch = RunService.Heartbeat:Connect(function() -- line: 67
            -- upvalues: p7 (copy), p8 (copy), EmoteTrack (copy), LastInput (copy), IdleRejoin (copy)
            local v2 = EmoteTrack.Length > 0 and EmoteTrack.TimePosition >= EmoteTrack.Length - 0.3

            if IdleRejoin.LastInput == LastInput and EmoteTrack.IsPlaying and not v2 and p7:CanEmote(p8) then
                return
            end

            p7:StopEmote()
        end)
    end,
    CheckIdle = function(p10) -- CheckIdle | line: 76
        -- upvalues: Players (copy), IdleRejoin (copy)
        if IdleRejoin.LastInput ~= p10.EmoteSince then
            p10.EmoteSince = IdleRejoin.LastInput
            p10.EmotesPlayed = 0
        end

        if p10.EmoteTrack then
            return
        end

        local Interval = p10.Config.IdleEmoteConfig.Interval
        local v3 = os.clock() - p10.EmoteSince

        if v3 < (p10.EmotesPlayed + 1) * Interval then
            return
        end

        local Character = Players.LocalPlayer.Character
        local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
        local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

        if Animator and p10:CanEmote(Humanoid) then
            p10.EmotesPlayed = math.floor(v3 / Interval)
            p10:PlayEmote(Humanoid, Animator)
        end
    end,
    Init = function(p11) -- Init | line: 103
        -- upvalues: IdleRejoin (copy)
        p11.EmoteTracks = {}
        p11.EmoteSince = IdleRejoin.LastInput
        p11.EmotesPlayed = 0
        task.spawn(function() -- line: 107
            -- upvalues: p11 (copy)
            while true do
                task.wait(1)
                p11:CheckIdle()
            end
        end)
    end
}
