-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local LocalPlayer = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")

function SetCameraStraight() -- line: 7
    -- upvalues: LocalPlayer (copy)
    local function v1() -- line: 8
        -- upvalues: LocalPlayer (copy)
        workspace.CurrentCamera.CFrame = CFrame.lookAlong(LocalPlayer.Character.HumanoidRootPart.Position, LocalPlayer.Character.HumanoidRootPart.CFrame.LookVector) * CFrame.Angles(-0.30543261909900765, 0, 0)
        LocalPlayer.CameraMaxZoomDistance = 11
        LocalPlayer.CameraMinZoomDistance = 0
        task.wait()
        LocalPlayer.CameraMaxZoomDistance = 128
    end

    local ok, result = pcall(v1)

    if not ok then
        print(result)
    end
end

local RemoteEvent = script:WaitForChild("RemoteEvent")

if RunService:IsClient() then
    RemoteEvent.OnClientEvent:Connect(SetCameraStraight)
end

return function(p1) -- line: 27
    -- upvalues: RunService (copy), RemoteEvent (copy)
    if RunService:IsServer() then
        assert(p1, "provide player when calling from server")
        RemoteEvent:FireClient(p1)
    else
        SetCameraStraight()
    end
end
