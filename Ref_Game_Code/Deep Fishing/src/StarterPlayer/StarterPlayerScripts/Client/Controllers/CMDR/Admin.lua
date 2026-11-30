-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local t1 = {}
local LocalPlayer = Players.LocalPlayer
local t2 = {
    Enum.KeyCode.Space,
    Enum.KeyCode.E
}
local t3 = {
    Enum.KeyCode.LeftControl,
    Enum.KeyCode.Q
}

local function characterParts() -- line: 31
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character
    local v1, v2

    if Character then
        v2 = Character:FindFirstChild("HumanoidRootPart")
        v1 = Character:FindFirstChildOfClass("Humanoid")
    else
        v1 = Character
        v2 = Character
    end

    return Character, v2, v1
end

local function anyKeyDown(p1) -- line: 38
    -- upvalues: UserInputService (copy)
    for _, v3 in ipairs(p1) do
        if UserInputService:IsKeyDown(v3) then
            return true
        end
    end

    return false
end

function t1.Controls(p2) -- line: 47
    -- upvalues: LocalPlayer (copy)
    if p2.ControlModule ~= nil then
        return p2.ControlModule or nil
    end

    local function v4() -- line: 49
        -- upvalues: LocalPlayer (copy)
        local v5 = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 5)

        return v5 and require(v5):GetControls()
    end

    local ok, result = pcall(v4)

    p2.ControlModule = ok and result or false

    return p2.ControlModule or nil
end

function t1.Snap(p3, p4, p5) -- line: 58
    local v6 = RaycastParams.new()

    v6.FilterType = Enum.RaycastFilterType.Exclude

    local t4 = {
        p5
    }
    local v7 = p3.Modules.World.WorldFolder.Interactable()

    if v7 then
        table.insert(t4, v7)
    end

    v6.FilterDescendantsInstances = t4

    local v8 = workspace:Raycast(p4.Position + Vector3.new(0, 40, 0), Vector3.new(0, -200, 0), v6)

    if v8 then
        return p4.Rotation + v8.Position + Vector3.new(0, 3, 0)
    end

    return p4
end

function t1.Place(p6, p7, p8) -- line: 74
    -- upvalues: LocalPlayer (copy)
    local v9 = p7
    local Character = LocalPlayer.Character
    local v10, v11, v12, v13

    if Character then
        v12 = Character:FindFirstChild("HumanoidRootPart")
        v10 = Character:FindFirstChildOfClass("Humanoid")

        if v12 then
            if p8 then
                v11 = p6:Snap(p7, Character)
                v9 = v11
            else
                v11 = p7
            end

            v13 = false
        else
            v13 = true
        end
    else
        v12 = Character
        v10 = Character
        v13 = true
    end

    if v13 then
        return
    end

    Character:PivotTo(v11)
    v12.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
    task.spawn(function() -- line: 85
        -- upvalues: v9 (ref), Character (copy), v10 (ref), v12 (ref), LocalPlayer (copy)
        for _ = 1, 8 do
            task.wait(0.15)

            if LocalPlayer.Character ~= Character or not v12.Parent or v10 and v10.MoveDirection.Magnitude > 0 then
                return
            end

            local v14 = v12.Position - v9.Position

            if Vector3.new(v14.X, 0, v14.Z).Magnitude > 4 then
                Character:PivotTo(v9)
            end
        end
    end)
end

function t1.Travel(p9, p10) -- line: 104
    local t5 = {}

    p9.TravelToken = t5

    local v16 = if type(p10.CFrame) == "table" and #p10.CFrame == 12 then CFrame.new(table.unpack(p10.CFrame)) else nil

    local function land() -- line: 110
        -- upvalues: p9 (copy), p10 (copy), v16 (copy)
        if v16 then
            p9:Place(v16, p10.Snap)
        else
            p9.Controllers.Map:SpawnInWorld()
        end
    end

    if p10.Changed then
        local spawn = task.spawn

        spawn(function() -- line: 123
            -- upvalues: p9 (copy), p10 (copy), t5 (copy), v16 (copy)
            local Iris = p9.Modules.UI.Iris

            Iris:In()

            if p9.TravelToken ~= t5 then
                return
            end

            p9.Controllers.Map:EnsureWorld(p10.World)

            if v16 then
                p9:Place(v16, p10.Snap)
            else
                p9.Controllers.Map:SpawnInWorld()
            end

            task.wait(0.15)

            if p9.TravelToken ~= t5 then
                return
            end

            p9.TravelToken = nil
            Iris:Out()
            p9.Controllers.Hud.MapNotifications:Location(p10.World)
        end)
    elseif v16 then
        p9:Place(v16, p10.Snap)
    else
        p9.Controllers.Map:SpawnInWorld()
    end
end

function t1.StopFly(p11) -- line: 141
    local FlyState = p11.FlyState

    if not FlyState then
        return
    end

    p11.FlyState = nil
    FlyState.Connection:Disconnect()
    FlyState.Attachment:Destroy()

    if FlyState.Humanoid.Parent then
        FlyState.Humanoid.PlatformStand = false
        FlyState.Humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
    end
end

function t1.Fly(p12, p13) -- line: 157
    -- upvalues: RunService (copy), UserInputService (copy), LocalPlayer (copy), t2 (copy), t3 (copy)
    p12:StopFly()

    if p13.Enabled then
        local Character = LocalPlayer.Character
        local v18

        if Character then
            v18 = Character:FindFirstChild("HumanoidRootPart")
            Character = Character:FindFirstChildOfClass("Humanoid")
        else
            v18 = Character
        end

        if not v18 or not Character then
            return
        end

        local Attachment = Instance.new("Attachment")

        Attachment.Name = "AdminFly"
        Attachment.Parent = v18

        local LinearVelocity = Instance.new("LinearVelocity")

        LinearVelocity.Attachment0 = Attachment
        LinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
        LinearVelocity.MaxForce = 1e999
        LinearVelocity.VectorVelocity = Vector3.new(0, 0, 0)
        LinearVelocity.Parent = Attachment

        local AlignOrientation = Instance.new("AlignOrientation")

        AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
        AlignOrientation.Attachment0 = Attachment
        AlignOrientation.MaxTorque = 1e999
        AlignOrientation.Responsiveness = 200
        AlignOrientation.CFrame = v18.CFrame.Rotation
        AlignOrientation.Parent = Attachment
        Character.PlatformStand = true

        local v19 = tonumber(p13.Speed) or 60
        local v20 = p12:Controls()

        p12.FlyState = {
            Attachment = Attachment,
            Humanoid = Character,
            Connection = RunService.RenderStepped:Connect(function() -- line: 193
                -- upvalues: Character (ref), LinearVelocity (copy), AlignOrientation (copy), v19 (copy), v20 (copy), UserInputService (copy), t2 (copy), t3 (copy)
                local CurrentCamera = workspace.CurrentCamera

                if not CurrentCamera then
                    return
                end

                local LookVector = CurrentCamera.CFrame.LookVector
                local v21

                if v20 then
                    local MoveVector = v20:GetMoveVector()

                    v21 = CurrentCamera.CFrame.RightVector * MoveVector.X - LookVector * MoveVector.Z
                else
                    v21 = Character.MoveDirection
                end

                if not UserInputService:GetFocusedTextBox() then
                    local v22 = false
                    local v23

                    for _, v24 in ipairs(t2) do
                        if UserInputService:IsKeyDown(v24) then
                            v23 = true
                            v22 = true
                            break
                        end
                    end

                    if not v22 then
                        v23 = false
                    end

                    local v25 = if v23 then 1 else 0
                    local v26 = false
                    local v27

                    for _, v28 in ipairs(t3) do
                        if UserInputService:IsKeyDown(v28) then
                            v27 = true
                            v26 = true
                            break
                        end
                    end

                    if not v26 then
                        v27 = false
                    end

                    v21 += Vector3.new(0, 1, 0) * (v25 - (if v27 then 1 else 0))
                end

                if v21.Magnitude > 1 then
                    v21 = v21.Unit
                end

                LinearVelocity.VectorVelocity = v21 * v19

                local v29 = Vector3.new(LookVector.X, 0, LookVector.Z)

                if v29.Magnitude > 0.001 then
                    AlignOrientation.CFrame = CFrame.lookAt(Vector3.new(0, 0, 0), v29)
                end
            end)
        }
    end
end

function t1.StopNoclip(p14) -- line: 223
    local NoclipState = p14.NoclipState

    if not NoclipState then
        return
    end

    p14.NoclipState = nil
    NoclipState.Connection:Disconnect()

    for v30 in pairs(NoclipState.Parts) do
        if v30.Parent then
            v30.CanCollide = true
        end
    end
end

function t1.Noclip(p15, p16) -- line: 238
    -- upvalues: RunService (copy), LocalPlayer (copy)
    p15:StopNoclip()

    if p16.Enabled then
        local Character = LocalPlayer.Character

        if Character then
            local t7 = {}

            p15.NoclipState = {
                Parts = t7,
                Connection = RunService.Stepped:Connect(function() -- line: 250
                    -- upvalues: Character (copy), t7 (copy)
                    for _, descendant in ipairs(Character:GetDescendants()) do
                        if descendant:IsA("BasePart") and descendant.CanCollide then
                            t7[descendant] = true
                            descendant.CanCollide = false
                        end
                    end
                end)
            }
        end
    end
end

function t1.Speed(_, p18) -- line: 261
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character

    if Character then
        Character:FindFirstChild("HumanoidRootPart")
        Character = Character:FindFirstChildOfClass("Humanoid")
    end

    if Character then
        Character.WalkSpeed = tonumber(p18.Value) or 16
    end
end

function t1.StopSpectate(p19) -- line: 268
    -- upvalues: LocalPlayer (copy)
    local SpectateState = p19.SpectateState

    if not SpectateState then
        return
    end

    p19.SpectateState = nil
    SpectateState.Respawn:Disconnect()
    SpectateState.Leave:Disconnect()

    local Character = LocalPlayer.Character

    if Character then
        Character:FindFirstChild("HumanoidRootPart")
        Character = Character:FindFirstChildOfClass("Humanoid")
    end

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and Character then
        CurrentCamera.CameraSubject = Character
    end
end

function t1.Spectate(p20, p21) -- line: 283
    -- upvalues: Players (copy)
    p20:StopSpectate()

    local v31 = p21.UserId and Players:GetPlayerByUserId(p21.UserId)

    if not v31 then
        return
    end

    local t9 = {}

    local function follow(p22) -- line: 291
        -- upvalues: p20 (copy), t9 (copy)
        local v32 = p22 and p22:WaitForChild("Humanoid", 5)
        local CurrentCamera = workspace.CurrentCamera

        if p20.SpectateState == t9 and v32 and CurrentCamera then
            CurrentCamera.CameraSubject = v32
        end
    end

    t9.Respawn = v31.CharacterAdded:Connect(follow)
    t9.Leave = Players.PlayerRemoving:Connect(function(p23) -- line: 299
        -- upvalues: p20 (copy), v31 (copy)
        if p23 == v31 then
            p20:StopSpectate()
        end
    end)
    p20.SpectateState = t9
    task.spawn(follow, v31.Character)
end

function t1.Run(p24, p25) -- line: 308
    if p25.Action == "Travel" then
        p24:Travel(p25)
    elseif p25.Action == "Fly" then
        p24:Fly(p25)
    elseif p25.Action == "Noclip" then
        p24:Noclip(p25)
    elseif p25.Action == "Speed" then
        p24:Speed(p25)
    elseif p25.Action == "Spectate" then
        p24:Spectate(p25)
    end
end

function t1.Init(p26) -- line: 322
    -- upvalues: LocalPlayer (copy)
    LocalPlayer.CharacterAdded:Connect(function() -- line: 324
        -- upvalues: p26 (copy)
        p26:StopFly()
        p26:StopNoclip()
        p26:StopSpectate()
    end)
end

return t1
