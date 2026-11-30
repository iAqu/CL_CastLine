-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")

game:GetService("ReplicatedStorage")

local v1
local BindableEvent = Instance.new("BindableEvent")

BindableEvent.Event:Connect(function(...) -- line: 32
    -- upvalues: RunService (copy), v1 (ref)
    if RunService:IsClient() and not v1 then
        v1 = require(script.Core)
    end

    v1(...)
end)

local RemoteEvent = script:FindFirstChild("RemoteEvent")

if not RemoteEvent then
    repeat
        task.wait()
    until script:FindFirstChild("RemoteEvent")
end

if RunService:IsClient() then
    RemoteEvent.OnClientEvent:Connect(function(...) -- line: 45
        -- upvalues: BindableEvent (copy)
        BindableEvent:Fire(...)
    end)
end

return function(p1) -- line: 50
    -- upvalues: RunService (copy), BindableEvent (copy), RemoteEvent (copy)
    if not RunService:IsServer() then
        BindableEvent:Fire(p1)

        return
    end

    assert(p1.Player, "provide player when calling from server")
    RemoteEvent:FireClient(p1.Player, p1)
end
