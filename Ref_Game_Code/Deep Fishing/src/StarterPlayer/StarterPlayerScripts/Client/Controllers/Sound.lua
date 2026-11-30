-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local SoundService = game:GetService("SoundService")
local ContentProvider = game:GetService("ContentProvider")
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")
local WaitFor = require(game.ReplicatedStorage.Shared.Utils.Common.WaitFor)
local t1 = {
    15, 45, 120
}
local t2 = {
    Success = true,
    Loading = true,
    None = true
}
local v1 = TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
local v2 = TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
local v3 = TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
local v4 = TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
local v5 = TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.In)

return {
    Play = function(_, p2, p3) -- Play | line: 32
        -- upvalues: SoundService (copy), Debris (copy)
        local v6 = SoundService:FindFirstChild(p2, true)

        if v6 then
            if p3 then
                local clone = v6:Clone()

                clone.Parent = p3
                clone:Play()
                Debris:AddItem(clone, clone.TimeLength)
            else
                SoundService:PlayLocalSound(v6)
            end
        end
    end,
    AdoptCharacterSounds = function(p4, p5) -- AdoptCharacterSounds | line: 46
        -- upvalues: Players (copy)
        if p4.CharacterSoundsConnection then
            p4.CharacterSoundsConnection:Disconnect()
            p4.CharacterSoundsConnection = nil
        end

        task.spawn(function() -- line: 51
            -- upvalues: p4 (copy), p5 (copy), Players (copy)
            local v7 = p5:WaitForChild("HumanoidRootPart", 10)

            if v7 and p5 == Players.LocalPlayer.Character then
                local SFXGroup = p4.SFXGroup

                if SFXGroup then
                    local function adopt(p6) -- line: 62
                        -- upvalues: SFXGroup (copy)
                        if p6:IsA("Sound") and not p6.SoundGroup then
                            p6.SoundGroup = SFXGroup
                        end
                    end

                    for _, child in ipairs(v7:GetChildren()) do
                        if child:IsA("Sound") and not child.SoundGroup then
                            child.SoundGroup = SFXGroup
                        end
                    end

                    p4.CharacterSoundsConnection = v7.ChildAdded:Connect(adopt)
                end
            end
        end)
    end,
    CancelFade = function(p7, p8) -- CancelFade | line: 75
        local v8 = p7.MusicFades[p8]

        if v8 then
            v8:Cancel()
            p7.MusicFades[p8] = nil
        end
    end,
    FadeTrack = function(p9, p10, p11, p12) -- FadeTrack | line: 83
        -- upvalues: TweenService (copy)
        p9:CancelFade(p10)

        local tween = TweenService:Create(p10, p12, {
            Volume = p11
        })

        p9.MusicFades[p10] = tween
        tween:Play()

        return tween
    end,
    TrackState = function(p13, p14) -- TrackState | line: 92
        local v9 = p13.Tracks[p14]

        if v9 then
            return v9
        end

        local t4 = {
            Failures = 0
        }

        p13.Tracks[p14] = t4
        p13.MusicVolumes[p14] = p14.Volume

        if p13.MusicGroup and p14.SoundGroup ~= p13.MusicGroup then
            p14.SoundGroup = p13.MusicGroup
        end

        return t4
    end,
    BoatMusicDue = function(p15) -- BoatMusicDue | line: 108
        local Controllers = p15.Controllers
        local v10 = Controllers and Controllers.Boat

        if v10 and rawget(v10, "Seat") ~= nil then
            local v11 = p15.BoatSince or os.clock()

            p15.BoatSince = v11

            return os.clock() - p15.BoatSince >= (p15.Config.MusicConfig.BoatDelay or 20)
        end

        p15.BoatSince = nil

        return false
    end,
    CurrentPlaylist = function(p16) -- CurrentPlaylist | line: 119
        local MusicGroup = p16.MusicGroup

        if not MusicGroup then
            return nil
        end

        local MusicConfig = p16.Config.MusicConfig
        local Override = MusicConfig.Override

        if not Override and MusicConfig.Boat and p16:BoatMusicDue() then
            Override = MusicConfig.Boat
        end

        if not Override then
            local v12 = p16.Modules.World.WorldFolder.Get()

            if not v12 and (p16.Playlist or os.clock() - p16.BootedAt < 10) then
                return p16.Playlist
            end

            v12 = v12 and (p16.Config.WorldsConfig.ParentOf(v12.Name) or v12.Name)

            local v13 = if v12 then MusicConfig.Playlists[v12] else nil

            Override = if not v12 or not v13 then MusicConfig.Default else v13
        end

        local v14

        for _, v15 in ipairs({
                Override,
                MusicConfig.Default
            }) do
            v14 = MusicGroup:FindFirstChild(v15)

            if v14 and v14:FindFirstChildWhichIsA("Sound") then
                break
            end

            v14 = nil
        end

        if not v14 and MusicGroup:FindFirstChildWhichIsA("Sound") then
            v14 = MusicGroup
        end

        p16.Playlist = v14

        return v14
    end,
    Bag = function(p17, p18) -- Bag | line: 153
        local v16 = p17.Bags[p18] or {}

        for i = #v16, 1, -1 do
            if v16[i].Parent ~= p18 then
                table.remove(v16, i)
            end
        end

        if #v16 == 0 then
            for _, child in ipairs(p18:GetChildren()) do
                if child:IsA("Sound") then
                    p17:TrackState(child)
                    table.insert(v16, child)
                end
            end

            for i = #v16, 2, -1 do
                local v17 = math.random(1, i)
                local v18 = v16[v17]
                local v19 = v16[i]

                v16[i] = v18
                v16[v17] = v19
            end

            if #v16 > 1 and v16[#v16] == p17.CurrentTrack then
                local v20 = #v16
                local v21 = v16[1]
                local v22 = v16[#v16]

                v16[v20] = v21
                v16[1] = v22
            end
        end

        p17.Bags[p18] = v16

        return v16
    end,
    Report = function(p19, p20, p21, p22, p23) -- Report | line: 181
        -- upvalues: Stats (copy)
        local MusicConfig = p19.Config.MusicConfig
        local MB = MusicConfig.Bucket(Stats:GetTotalMemoryUsageMb(), MusicConfig.MemoryBuckets, "MB")
        local v23 = if p22 then p22.Name else ""

        p19.Events.Client("SoundLoadFailed"):Fire(true, p20, p21.Name, v23, p23, MB)
    end,
    Request = function(p24, p25) -- Request | line: 191
        -- upvalues: ContentProvider (copy)
        local v24 = p24:TrackState(p25)

        if p25.IsLoaded or v24.Requested or v24.RetryAt and os.clock() < v24.RetryAt then
            return
        end

        if v24.Refused then
            local SoundId = p25.SoundId

            p25.SoundId = ""
            p25.SoundId = SoundId
        end

        v24.RetryAt = nil
        v24.Refused = false
        v24.Status = nil
        v24.Requested = os.clock()
        task.spawn(function() -- line: 205
            -- upvalues: p25 (copy), v24 (copy), ContentProvider (copy)
            local function v25() -- line: 206
                -- upvalues: p25 (copy), v24 (copy), ContentProvider (copy)
                ContentProvider:PreloadAsync({
                    p25
                }, function(_, p27) -- line: 207
                    -- upvalues: v24 (copy)
                    v24.Status = p27.Name
                end)
            end

            if not pcall(v25) then
                v24.Status = "Error"
            end
        end)
    end,
    CheckLoad = function(p28, p29, p30) -- CheckLoad | line: 217
        -- upvalues: t1 (copy), t2 (copy)
        local v26 = p28:TrackState(p29)

        if p29.IsLoaded then
            v26.Requested = nil
            v26.RetryAt = nil

            if v26.Reported and not v26.Recovered then
                v26.Recovered = true
                p28:Report("Recovered", p30, p29, v26.Status or "Success")
            end
        elseif v26.Requested then
            local Status = v26.Status
            local v27 = Status ~= nil and not t2[Status]

            if not v27 and os.clock() - v26.Requested < 20 then
                return
            end

            v26.Requested = nil
            v26.Refused = v27
            v26.Failures += 1
            v26.RetryAt = os.clock() + t1[math.min(v26.Failures, #t1)]

            if not v26.Reported then
                v26.Reported = true
                p28:Report("Failed", p30, p29, if v27 then Status else "Timeout")
            end
        end
    end,
    Prefetch = function(p31, p32) -- Prefetch | line: 247
        local v29 = p31:Bag(p32)
        local v30 = #v29
        local n1 = 0

        for i = v30, 1, -1 do
            local v31 = v29[i]

            p31:CheckLoad(v31, p32)

            local v32

            if v31 == p31.CurrentTrack then
                v32 = n1
            else
                p31:Request(v31)

                if v31.IsLoaded or p31:TrackState(v31).Requested then
                    v32 = n1 + 1

                    if v32 >= 3 then
                        return
                    end
                else
                    v32 = n1
                end
            end

            n1 = v32
        end
    end,
    PickReady = function(p33, p34) -- PickReady | line: 265
        p33:Prefetch(p34)

        local v33 = p33:Bag(p34)

        for i = #v33, 1, -1 do
            local v34 = v33[i]

            if v34.IsLoaded and v34 ~= p33.CurrentTrack then
                table.remove(v33, i)

                return v34
            end
        end

        return nil
    end,
    ReportStart = function(p35, p36) -- ReportStart | line: 278
        if p35.StartReported or not p35.MusicAskedAt then
            return
        end

        p35.StartReported = true

        local MusicConfig = p35.Config.MusicConfig

        p35:Report("Started", p36, nil, MusicConfig.Bucket(os.clock() - p35.MusicAskedAt, MusicConfig.StartBuckets, "s"))
    end,
    StartTrack = function(p37, p38, p39) -- StartTrack | line: 287
        local v35 = p37.MusicVolumes[p38] or p38.Volume

        p37:CancelFade(p38)
        p38.Volume = 0
        p38.TimePosition = 0
        p38:Play()
        p37:FadeTrack(p38, v35, p39)
    end,
    FadeOutTrack = function(p40, p41, p42) -- FadeOutTrack | line: 297
        local v36 = p40.MusicVolumes[p41] or p41.Volume

        p40:FadeTrack(p41, 0, p42).Completed:Connect(function(p43) -- line: 301
            -- upvalues: p41 (copy), v36 (copy)
            if p43 == Enum.PlaybackState.Completed then
                p41:Stop()
                p41.Volume = v36
            end
        end)
    end,
    AwaitTail = function(p44, p45, p46, p47) -- AwaitTail | line: 310
        local v37 = os.clock() + p45.TimeLength + 15
        local v38 = os.clock() + 1

        while true do
            if p44.MusicToken ~= p47 then
                return "Stopped"
            end

            task.wait(0.25)

            if p44.MusicToken ~= p47 then
                return "Stopped"
            end

            if p44:CurrentPlaylist() == p46 then
                if not p45.IsPlaying or v37 < os.clock() then
                    return "Next"
                end

                local v39 = p45.TimeLength - p45.TimePosition

                if v39 > 0 and v39 <= 4 then
                    return "Next"
                end

                if v38 <= os.clock() then
                    v38 = os.clock() + 1
                    p44:Prefetch(p46)
                end

                continue
            end

            break
        end

        return "World"
    end,
    MusicLoop = function(p48, p49) -- MusicLoop | line: 340
        -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy)
        while true do
            if p48.MusicToken == p49 then
                local v40 = p48:CurrentPlaylist()

                if not v40 then
                    task.wait(0.25)
                    continue
                end

                local CurrentTrack = p48.CurrentTrack
                local v41 = p48:PickReady(v40)

                if not v41 then
                    if not CurrentTrack then
                        task.wait(0.25)
                        continue
                    end

                    if CurrentTrack.Parent ~= v40 then
                        task.wait(0.25)
                        continue
                    end

                    if not CurrentTrack.IsLoaded then
                        task.wait(0.25)
                        continue
                    end

                    if CurrentTrack.IsPlaying then
                        task.wait(0.25)
                        continue
                    end

                    v41 = CurrentTrack
                end

                local v42 = CurrentTrack ~= nil and CurrentTrack.Parent ~= v40

                p48.CurrentTrack = v41
                p48:StartTrack(v41, if v42 then v3 else v1)

                if CurrentTrack and CurrentTrack ~= v41 then
                    local v43 = if v42 then v4 else v2

                    p48:FadeOutTrack(CurrentTrack, v43)
                end

                p48:ReportStart(v40)

                if p48:AwaitTail(v41, v40, p49) == "Stopped" then
                    break
                end

                continue
            end

            return
        end
    end,
    StartMusic = function(p50) -- StartMusic | line: 373
        p50.MusicAskedAt = p50.MusicAskedAt or os.clock()
        p50.MusicToken += 1

        local MusicToken = p50.MusicToken

        task.spawn(function() -- line: 378
            -- upvalues: p50 (copy), MusicToken (copy)
            p50:MusicLoop(MusicToken)
        end)
    end,
    StopMusic = function(p51) -- StopMusic | line: 383
        -- upvalues: v5 (copy)
        p51.MusicToken += 1

        local CurrentTrack = p51.CurrentTrack

        p51.CurrentTrack = nil

        if CurrentTrack then
            p51:FadeOutTrack(CurrentTrack, v5)
        end
    end,
    SetMusicEnabled = function(p52, p53) -- SetMusicEnabled | line: 393
        if p52.MusicEnabled ~= p53 then
            p52.MusicEnabled = p53

            if p53 then
                p52:StartMusic()
            else
                p52:StopMusic()
            end
        end
    end,
    Init = function(p54) -- Init | line: 406
        -- upvalues: SoundService (copy), Players (copy), WaitFor (copy)
        p54.Bags = {}
        p54.Tracks = {}
        p54.MusicFades = {}
        p54.MusicVolumes = {}
        p54.MusicToken = 0
        p54.CurrentTrack = nil
        p54.Playlist = nil
        p54.MusicEnabled = nil
        p54.BootedAt = os.clock()
        p54.MusicAskedAt = nil
        p54.StartReported = false
        p54.SFXGroup = WaitFor.Child(SoundService, "SFX")
        p54.FishingGroup = WaitFor.Child(SoundService, "Fishing")
        p54.MusicGroup = WaitFor.Child(SoundService, "Music")

        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer.Character then
            p54:AdoptCharacterSounds(LocalPlayer.Character)
        end

        LocalPlayer.CharacterAdded:Connect(function(p55) -- line: 427
            -- upvalues: p54 (copy)
            p54:AdoptCharacterSounds(p55)
        end)

        if p54.MusicGroup then
            local MusicGroup = p54.MusicGroup

            if p54.Config.MusicVolume > 0 then
                MusicGroup.Volume = p54.Config.MusicVolume
            else
                MusicGroup.Volume = 0.05
            end
        end

        p54.PlayerData:OnUpdate("Settings", function(p56) -- line: 435
            -- upvalues: p54 (copy)
            if p54.SFXGroup then
                p54.SFXGroup.Volume = p56.SFX and 0.5 or 0
            end

            if p54.FishingGroup then
                p54.FishingGroup.Volume = p56.SFX and 0.5 or 0
            end

            p54:SetMusicEnabled(p56.Music ~= false)
        end)

        local Settings = p54.PlayerData:Get().Settings

        p54:SetMusicEnabled(not Settings or Settings.Music ~= false)
    end
}
