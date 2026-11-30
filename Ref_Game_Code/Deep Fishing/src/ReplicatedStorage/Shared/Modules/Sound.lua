-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local SoundService = game:GetService("SoundService")
local RunService = game:GetService("RunService")

game:GetService("Debris")

local SFXFolder = require(game.ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local t1 = {}

function t1.Play(p1) -- line: 46
    -- upvalues: SoundService (copy), SFXFolder (copy)
    assert(p1, "config not provided")

    local v1 = typeof(p1) == "string" and {
        Name = p1
    } or p1
    local v2 = SoundService:FindFirstChild(v1.Name, true)

    if v2 then
        local clone = v2:Clone()

        clone.Volume = v1.Volume or v2.Volume * (v1.VolumeScale or 1)
        clone.PlaybackSpeed = v1.PlaybackSpeed or v2.PlaybackSpeed
        clone.PlayOnRemove = false

        local v3 = false

        clone.Destroying:Once(function() -- line: 63
            -- upvalues: v3 (ref)
            v3 = true
        end)
        task.delay(v1.Delay or 0, function() -- line: 67
            -- upvalues: v1 (copy), clone (copy), v3 (ref), SFXFolder (copy)
            if v3 then
                return
            end

            clone.Parent = v1.Parent or v1.Instance or SFXFolder()

            if not clone.IsLoaded then
                local thread = coroutine.running()
                local v4
                local connection = clone.Loaded:Once(function() -- line: 76
                    -- upvalues: thread (copy), v4 (ref)
                    if v4 then
                        task.cancel(v4)
                    end

                    task.spawn(thread)
                end)

                v4 = task.delay(5, function() -- line: 82
                    -- upvalues: thread (copy), connection (copy)
                    connection:Disconnect()
                    task.spawn(thread)
                end)
                coroutine.yield()
            end

            if not v3 then
                if clone.IsLoaded then
                    clone.Ended:Once(function() -- line: 96
                        -- upvalues: clone (copy)
                        clone:Destroy()
                    end)
                    clone.Stopped:Once(function() -- line: 99
                        -- upvalues: clone (copy)
                        clone:Destroy()
                    end)
                    clone:Play()
                else
                    clone:Destroy()
                end
            end
        end)

        return clone
    end

    warn((("Sound %* not found"):format(v1.Name)))

    return nil
end

function t1.PlayAt(p2) -- line: 108
    -- upvalues: t1 (copy)
    local Attachment = Instance.new("Attachment")

    Attachment.Name = p2.Name
    Attachment.Position = p2.Position
    Attachment.Parent = workspace.Terrain

    local v5 = t1.Play({
        Name = p2.Name,
        Volume = p2.Volume,
        VolumeScale = p2.VolumeScale,
        PlaybackSpeed = p2.PlaybackSpeed,
        Delay = p2.Delay,
        Parent = Attachment
    })

    if v5 then
        v5.RollOffMinDistance = p2.RollOffMinDistance or v5.RollOffMinDistance
        v5.RollOffMaxDistance = p2.RollOffMaxDistance or v5.RollOffMaxDistance
        v5.Destroying:Once(function() -- line: 129
            -- upvalues: Attachment (copy)
            Attachment:Destroy()
        end)

        return v5
    end

    Attachment:Destroy()

    return nil
end

function t1.PlayRandomFromSoundGroup(p3) -- line: 135
    -- upvalues: SoundService (copy), t1 (copy)
    local v6 = typeof(p3) == "string" and {
        Name = p3
    } or p3
    local Name = v6.Name

    assert(Name, "soundGroupName not provided")

    local v7 = SoundService:FindFirstChild(Name)

    if not v7 then
        warn(string.format("SoundGroup %s not found", Name))

        return
    end

    local Children = v7:GetChildren()
    local v8 = #Children

    if v8 == 0 then
        warn(string.format("SoundGroup %s has no sounds", Name))
    else
        local v9 = Children[math.random(v8)]
        local v10 = v6 or {}

        v10.Name = v9.Name

        if Name == "Typing" and v10.PlaybackSpeed == nil and v9:IsA("Sound") then
            v10.PlaybackSpeed = v9.PlaybackSpeed * (0.92 + math.random() * 0.16000000000000003)
        end

        t1.Play(v10)
    end
end

local RemoteEvent = script:FindFirstChild("RemoteEvent")

if not RemoteEvent then
    repeat
        task.wait()
        RemoteEvent = script:FindFirstChild("RemoteEvent")
    until RemoteEvent
end

if RunService:IsClient() then
    RemoteEvent.OnClientEvent:Connect(function(p4, p5) -- line: 169
        -- upvalues: t1 (copy)
        t1[p4](p5)
    end)
end

local function onCall(p6, p7) -- line: 174
    -- upvalues: RunService (copy), t1 (copy), RemoteEvent (ref)
    if not RunService:IsServer() then
        return t1[p6](p7)
    end

    if type(p7) ~= "table" or not p7.Player then
        assert(p7, "provide config when calling from server")
        assert(type(p7) == "table", "config is not a table")
        assert(p7.Instance, "provide instance when calling from server")

        return t1[p6](p7)
    end

    local RemoteEvent2 = RemoteEvent

    RemoteEvent2:FireClient(p7.Player, p6, p7)

    return nil
end

return {
    Play = function(p8) -- Play | line: 191
        -- upvalues: onCall (copy)
        return onCall("Play", p8)
    end,
    PlayAt = function(p9) -- PlayAt | line: 194
        -- upvalues: onCall (copy)
        return onCall("PlayAt", p9)
    end,
    PlayRandomFromSoundGroup = function(p10) -- PlayRandomFromSoundGroup | line: 197
        -- upvalues: onCall (copy)
        onCall("PlayRandomFromSoundGroup", p10)
    end
}
