-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Chat = ReplicatedStorage.Events.BindableEvents.Chat
local RemoteEvent = script:FindFirstChild("RemoteEvent")

if not RemoteEvent then
    repeat
        task.wait()
    until script:FindFirstChild("RemoteEvent")

    RemoteEvent = script.RemoteEvent
end

if RunService:IsClient() then
    RemoteEvent.OnClientEvent:Connect(function(p1) -- line: 13
        -- upvalues: Chat (copy)
        Chat:Fire(p1)
    end)
end

return function(p2) -- line: 18
    -- upvalues: RunService (copy), Chat (copy), RemoteEvent (ref)
    if not RunService:IsServer() then
        Chat:Fire(p2)

        return
    end

    assert(p2.Player, "provide player when calling from server")

    local RemoteEvent2 = RemoteEvent

    RemoteEvent2:FireClient(p2.Player, p2)
end
