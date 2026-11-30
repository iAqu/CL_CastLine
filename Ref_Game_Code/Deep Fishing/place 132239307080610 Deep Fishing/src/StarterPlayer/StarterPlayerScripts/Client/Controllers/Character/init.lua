-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ContextActionService = game:GetService("ContextActionService")
local t1 = {
    SubModules = script:GetChildren()
}

t1.States = {}

function waitForCharacter() -- line: 12
    -- upvalues: Players (copy)
    while true do
        local v1 = workspace:FindFirstChild(Players.LocalPlayer.Name)

        if not v1 then
            task.wait()
            continue
        end

        if v1:FindFirstChild("HumanoidRootPart") then
            break
        end

        task.wait()
    end

    return Players.LocalPlayer.Character
end

function t1.GetState(p1, p2) -- line: 23
    return p1.States[p2]
end

function t1.SetState(p3, p4, p5) -- line: 27
    p3.States[p4] = p5
end

function t1.GetControls(_) -- line: 31
    -- upvalues: Players (copy)
    local PlayerModule = Players.LocalPlayer.PlayerScripts:FindFirstChild("PlayerModule")

    if PlayerModule then
        return require(PlayerModule):GetControls()
    end
end

function t1.Freeze(p7) -- line: 39
    -- upvalues: ContextActionService (copy)
    local Controls = p7:GetControls()

    if Controls then
        Controls:Enable(false)
    end

    ContextActionService:BindAction("freezeMovement", function() -- line: 47
        return Enum.ContextActionResult.Sink
    end, false, unpack(Enum.PlayerActions:GetEnumItems()))
end

function t1.Unfreeze(p8) -- line: 53
    -- upvalues: ContextActionService (copy)
    local Controls = p8:GetControls()

    if Controls then
        Controls:Enable(true)
    end

    ContextActionService:UnbindAction("freezeMovement")
end

function t1.LookAt(p9, p10) -- line: 62
    if not (p10 and p10:IsA("PVInstance")) then
        return
    end

    local Character = p9.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return
    end

    p9.LookAtToken = (p9.LookAtToken or 0) + 1

    local LookAtToken = p9.LookAtToken

    task.spawn(function() -- line: 76
        -- upvalues: p9 (copy), p10 (copy), HumanoidRootPart (copy), LookAtToken (copy)
        local v3

        while true do
            if p9.LookAtToken == LookAtToken and HumanoidRootPart.Parent and p10.Parent then
                local v5 = p10:GetPivot().Position - HumanoidRootPart.Position
                local v4 = Vector3.new(v5.X, 0, v5.Z)

                if not (v4.Magnitude < 0.001) then
                    local LookVector = HumanoidRootPart.CFrame.LookVector
                    local v8 = math.atan2(-LookVector.X, -LookVector.Z)

                    v3 = math.atan2(-v4.X, -v4.Z)

                    local v11 = (v3 - v8 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793

                    if math.abs(v11) < 0.008726646259971648 then
                        break
                    end

                    local v13 = 1 - math.exp(-10 * task.wait())

                    HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v8 + v11 * v13, 0)
                    continue
                end
            end

            return
        end

        HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, v3, 0)
    end)
end

function t1.Init(p11) -- line: 101
    -- upvalues: Players (copy)
    p11.Character = waitForCharacter()
    p11:InitSubModules()

    local function onCharacterAdded() -- line: 105
        -- upvalues: p11 (copy)
        p11.Character = waitForCharacter()

        for _, v14 in p11.SubModules do
            if rawget(v14, "CharacterAdded") then
                task.spawn(v14.CharacterAdded, v14)
            end
        end
    end

    onCharacterAdded()
    Players.LocalPlayer.CharacterAdded:Connect(onCharacterAdded)
end

return t1
