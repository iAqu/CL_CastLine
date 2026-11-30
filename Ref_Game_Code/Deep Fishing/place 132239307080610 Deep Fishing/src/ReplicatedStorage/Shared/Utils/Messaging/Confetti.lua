-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("TextChatService")

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local MomentsConfig = require(ReplicatedStorage.Shared.Config.MomentsConfig)
local v1
local n1 = (-1e999)

function Main() -- line: 11
    -- upvalues: Players (copy), MomentsConfig (copy), v1 (ref), n1 (ref)
    local elapsed = os.clock()

    if elapsed - n1 < MomentsConfig.CONFETTI_GAP then
        return
    end

    n1 = elapsed

    local Misc = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Misc")

    if not v1 then
        local v2 = Misc:FindFirstChild("ConfettiModule", true)

        if v2 then
            v1 = require(v2)
        end
    end

    if v1 then
        v1.Play()
    end
end

local BindableEvent = Instance.new("BindableEvent")

BindableEvent.Event:Connect(Main)

local RemoteEvent = script:FindFirstChild("RemoteEvent")

if not RemoteEvent then
    repeat
        task.wait()
    until script:FindFirstChild("RemoteEvent")
end

if RunService:IsClient() then
    RemoteEvent.OnClientEvent:Connect(function(...) -- line: 38
        -- upvalues: BindableEvent (copy)
        BindableEvent:Fire(...)
    end)
end

return function(p1) -- line: 43
    -- upvalues: RunService (copy), BindableEvent (copy), RemoteEvent (copy)
    if not RunService:IsServer() then
        BindableEvent:Fire(p1)

        return
    end

    assert(p1.Player, "provide player when calling from server")
    RemoteEvent:FireClient(p1.Player, p1)
end
