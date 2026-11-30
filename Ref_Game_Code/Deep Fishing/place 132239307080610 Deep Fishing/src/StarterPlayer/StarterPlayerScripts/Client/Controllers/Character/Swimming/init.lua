-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Animation = require(ReplicatedStorage.Shared.UI.Modules.Animation)
local Libraries = script:WaitForChild("Libraries")
local SwimModule = require(Libraries.SwimModule)
local Zone = require(Libraries.Zone)
local UnderwaterLighting = require(Libraries.UnderwaterLighting)
local Configuration = script:WaitForChild("Configuration")
local v1 = CFrame.new(0, 1, -0.75)
local v2 = CFrame.new(0, -2.572, -0.75)
local v3 = CFrame.new(0, 1.322, -0.75)
local v4 = Color3.fromRGB(90, 220, 100)
local v5 = Color3.fromRGB(235, 70, 70)
local v6 = TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v7 = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In)
local t1 = {
    "TouchGui",
    "TouchControlFrame",
    "JumpButton"
}
local t2 = {
    "HUD",
    "Footer",
    "Pier"
}
local t3 = {
    SwimZone = false,
    DryParts = {},
    SwimConnections = {},
    SwimCleanup = false,
    Underwater = false,
    DiveMode = false,
    DiveSink = false,
    DiveMin = Vector3.new(0, 0, 0),
    DiveMax = Vector3.new(0, 0, 0),
    SetDive = function(p1, p2, p3, p4) -- SetDive | line: 76
        p1.DiveMode = p2
        p1.DiveSink = false

        if p3 and p4 then
            p1.DiveMin = p3
            p1.DiveMax = p4
        end
    end,
    SetUnderwater = function(p5, p6) -- SetUnderwater | line: 85
        -- upvalues: UnderwaterLighting (copy)
        if p5.Underwater == p6 then
            return
        end

        p5.Underwater = p6

        if p6 then
            UnderwaterLighting:Add()
        else
            UnderwaterLighting:Remove()

            local MutationEvent = rawget(p5.Controllers.Map, "MutationEvent")

            if MutationEvent then
                MutationEvent:RefreshSky()
            end
        end
    end
}

local function playSplash(p7, p8) -- line: 101
    -- upvalues: SoundService (copy)
    local v9 = math.clamp((p8 - 8) / 52, 0, 1)
    local Sound = Instance.new("Sound")

    Sound.Name = "Splash"
    Sound.SoundId = "rbxasset://sounds/impact_water.mp3"
    Sound.Volume = v9 * 0.5 + 0.3
    Sound.SoundGroup = SoundService:FindFirstChild("SFX")
    Sound.Parent = p7
    Sound.Ended:Once(function() -- line: 109
        -- upvalues: Sound (copy)
        Sound:Destroy()
    end)
    Sound:Play()
end

local function touchJumpButton() -- line: 115
    -- upvalues: t1 (copy)
    local PlayerGui = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")

    for _, v10 in ipairs(t1) do
        PlayerGui = PlayerGui and PlayerGui:FindFirstChild(v10)
    end

    return if PlayerGui and PlayerGui:IsA("GuiButton") then PlayerGui else nil
end

local function pierFrame() -- line: 123
    -- upvalues: t2 (copy)
    local PlayerGui = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")

    for _, v11 in ipairs(t2) do
        PlayerGui = PlayerGui and PlayerGui:FindFirstChild(v11)
    end

    return if PlayerGui and PlayerGui:IsA("Frame") then PlayerGui else nil
end

local function jumpHeld() -- line: 131
    -- upvalues: UserInputService (copy)
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        return true
    end

    for _, v12 in UserInputService:GetConnectedGamepads() do
        if UserInputService:IsGamepadButtonDown(v12, Enum.KeyCode.ButtonA) then
            return true
        end
    end

    return false
end

function t3.RebuildZone(p9) -- line: 143
    -- upvalues: CollectionService (copy), Zone (copy)
    if p9.SwimZone then
        p9.SwimZone:destroy()
    end

    local water_parts = CollectionService:GetTagged("water_parts")

    if #water_parts > 0 then
        p9.SwimZone = Zone.new(water_parts)
    else
        p9.SwimZone = false
    end
end

function t3.InDryRoom(p10, p11) -- line: 151
    for _, v13 in p10.DryParts do
        if v13:IsA("BasePart") and v13:IsDescendantOf(workspace) then
            local v14 = v13.CFrame:PointToObjectSpace(p11)
            local v15 = v13.Size * 0.5

            if math.abs(v14.X) <= v15.X and math.abs(v14.Y) <= v15.Y and math.abs(v14.Z) <= v15.Z then
                return true
            end
        end
    end

    return false
end

function t3.Unbind(p12) -- line: 164
    for _, v16 in p12.SwimConnections do
        v16:Disconnect()
    end

    table.clear(p12.SwimConnections)

    if p12.SwimCleanup then
        p12.SwimCleanup()
        p12.SwimCleanup = false
    end

    p12:SetUnderwater(false)
end

function t3.CharacterAdded(p13) -- line: 176
    -- upvalues: RunService (copy), TweenService (copy), UserInputService (copy), Sea (copy), Animation (copy), SwimModule (copy), Configuration (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), playSplash (copy), touchJumpButton (copy), pierFrame (copy), jumpHeld (copy)
    p13:Unbind()

    local Character = p13.Character
    local Humanoid = Character:WaitForChild("Humanoid")
    local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

    SwimModule:Bind(Humanoid, HumanoidRootPart)

    local TouchEnabled = UserInputService.TouchEnabled
    local v17 = HumanoidRootPart.AssemblyMass * workspace.Gravity
    local v18 = Sea.SurfaceY()
    local v19 = false
    local v20 = false
    local t4, v21, connection
    local v22 = false
    local v23 = false
    local v24, Teleport, v25, connection2, UIScale, v26
    local v27 = false
    local tween
    local n1 = 1
    local v28 = false
    local v29 = false

    local function toPier() -- line: 206
        -- upvalues: p13 (copy), t4 (ref)
        t4 = nil
        p13.Controllers.Map:SpawnInWorld()
    end

    local function setFrozen(p14) -- line: 211
        -- upvalues: p13 (copy), v29 (ref), toPier (copy)
        if v29 == p14 then
            return
        end

        v29 = p14

        if p14 then
            p13.Controllers.Character:Freeze()
            p13.Utils.Messaging.Notification({
                Text = "Your stamina ran out",
                Style = "Error",
                Duration = 3
            })
            task.spawn(toPier)

            return
        end

        p13.Controllers.Character:Unfreeze()
    end

    local function popPier(p15, p16) -- line: 229
        -- upvalues: UIScale (ref), v26 (ref), tween (ref), TweenService (copy), v6 (copy), v7 (copy)
        if tween then
            tween:Cancel()
            tween = nil
        end

        local UIScale2 = UIScale

        if UIScale2 and p16 and not p15.Visible then
            local v30 = v26 or UIScale2.Scale

            v26 = v30
            UIScale2.Scale = 0
            p15.Visible = true
        end

        local v31 = v26

        if not UIScale2 or not v31 then
            p15.Visible = p16

            return
        end

        local tween2 = TweenService:Create(UIScale2, if p16 then v6 else v7, {
            Scale = if p16 then v31 else 0
        })

        if not p16 then
            tween2.Completed:Connect(function(p17) -- line: 247
                -- upvalues: p15 (copy), UIScale2 (copy), v31 (copy)
                if p17 == Enum.PlaybackState.Completed then
                    p15.Visible = false
                    UIScale2.Scale = v31
                end
            end)
        end

        tween = tween2
        tween2:Play()
    end

    local function showPier(p18) -- line: 258
        -- upvalues: v24 (ref), Teleport (ref), v25 (ref), connection2 (ref), UIScale (ref), v27 (ref), n1 (ref), toPier (copy), popPier (copy), Animation (copy), v4 (copy), v5 (copy), pierFrame (copy)
        local v33 = if not (v24 and v24.Parent) then pierFrame() else v24

        if not v33 then
            return
        end

        if v33 ~= v24 then
            if connection2 then
                connection2:Disconnect()
                connection2 = nil
            end

            v24 = v33

            local Teleport2 = v33:FindFirstChild("Teleport")

            if not (Teleport2 and Teleport2:IsA("GuiButton")) then
                Teleport2 = nil
            end

            Teleport = Teleport2

            local Stamina = v33:FindFirstChild("Stamina")
            local v34 = Stamina and Stamina:FindFirstChild("Fill", true)

            if not (v34 and v34:IsA("Frame")) then
                v34 = nil
            end

            v25 = v34
            UIScale = v33:FindFirstChildOfClass("UIScale")

            if Teleport then
                Animation:InitButton(Teleport)
                connection2 = Teleport.Activated:Connect(toPier)
            end
        end

        local v35 = p18 or n1 < 1

        if v35 ~= v27 then
            v27 = v35
            popPier(v33, v35)
        end

        if v35 and Teleport and Teleport.Visible ~= p18 then
            Teleport.Visible = p18
        end

        local v36, v37

        if v25 and v25.Size.X.Scale ~= n1 then
            local v38 = v25

            v38.Size = UDim2.fromScale(n1, 1)
            v36 = v25
            v37 = if n1 < 0.25 then v5 else v4
            v36.BackgroundColor3 = v37
        end
    end

    local function holdJumpButton() -- line: 294
        -- upvalues: v21 (ref), connection (ref), v22 (ref), v23 (ref), touchJumpButton (copy)
        local v39 = touchJumpButton()

        if v39 then
            if v39 ~= v21 then
                if connection then
                    connection:Disconnect()
                end

                v21 = v39
                connection = v39.InputBegan:Connect(function(p19) -- line: 304
                    -- upvalues: v22 (ref), v23 (ref)
                    if p19.UserInputType ~= Enum.UserInputType.Touch or p19.UserInputState ~= Enum.UserInputState.Begin then
                        return
                    end

                    v22 = true
                    v23 = true

                    local connection

                    connection = p19:GetPropertyChangedSignal("UserInputState"):Connect(function() -- line: 309
                        -- upvalues: p19 (copy), connection (ref), v23 (ref)
                        if p19.UserInputState ~= Enum.UserInputState.End and p19.UserInputState ~= Enum.UserInputState.Cancel then
                            return
                        end

                        v23 = false
                        connection:Disconnect()
                    end)
                end)
            end

            if not v39.Visible then
                v39.Visible = true
            end
        end
    end

    local function diveStep(p20) -- line: 323
        -- upvalues: p13 (copy), Humanoid (copy), HumanoidRootPart (copy), v17 (copy), v23 (ref), SwimModule (copy), Configuration (copy)
        if not SwimModule.Enabled then
            SwimModule:Start()
        end

        local MoveDirection = Humanoid.MoveDirection
        local v40

        if MoveDirection.Magnitude > 0.01 then
            local LookVector = workspace.CurrentCamera.CFrame.LookVector
            local v41 = Vector3.new(LookVector.X, 0, LookVector.Z)
            local v42 = if v41.Magnitude > 0.01 then math.max(MoveDirection.Unit:Dot(v41.Unit), 0) else 0

            v40 = Vector3.new(MoveDirection.X, LookVector.Y * v42, MoveDirection.Z).Unit * 18
        else
            v40 = Vector3.new(0, 0, 0)
        end

        HumanoidRootPart.AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity:Lerp(v40, 1 - math.exp(p20 * -6))

        local v46 = (if Humanoid.Jump or v23 then 1 else 0) - (if p13.DiveSink then 1 else 0)
        local HumanoidRootPartPosition = HumanoidRootPart.Position
        local v51 = Vector3.new(math.clamp(HumanoidRootPartPosition.X, p13.DiveMin.X, p13.DiveMax.X), math.clamp(HumanoidRootPartPosition.Y + v46 * 12 * p20, p13.DiveMin.Y, p13.DiveMax.Y), (math.clamp(HumanoidRootPartPosition.Z, p13.DiveMin.Z, p13.DiveMax.Z)))

        if v51 ~= HumanoidRootPartPosition then
            HumanoidRootPart.CFrame += v51 - HumanoidRootPartPosition
        end

        local VectorForce = HumanoidRootPart:FindFirstChildOfClass("VectorForce")

        if VectorForce then
            VectorForce.Force = Vector3.new(0, v17, 0)
        end

        p13:SetUnderwater(Configuration:GetAttribute("UnderwaterLighting") == true)
    end

    local function step(p21) -- line: 356
        -- upvalues: p13 (copy), Character (copy), Humanoid (copy), HumanoidRootPart (copy), TouchEnabled (copy), v17 (copy), v18 (copy), v19 (ref), v20 (ref), t4 (ref), v22 (ref), v23 (ref), n1 (ref), v28 (ref), v29 (ref), setFrozen (copy), showPier (copy), holdJumpButton (copy), diveStep (copy), Sea (copy), SwimModule (copy), Configuration (copy), v1 (copy), v2 (copy), v3 (copy), playSplash (copy), jumpHeld (copy)
        if p13.DiveMode then
            diveStep(p21)
        elseif #p13.DryParts > 0 and p13:InDryRoom(HumanoidRootPart.Position) then
            if SwimModule.Enabled then
                SwimModule:Stop()
            end

            t4 = nil
            v19 = false
            v28 = false

            local v53 = n1

            n1 = math.min(v53 + p21 / 5, 1)

            if v29 ~= false then
                v29 = false
                p13.Controllers.Character:Unfreeze()
            end

            showPier(false)

            if Character:GetAttribute("Swimming") then
                Character:SetAttribute("Swimming", false)
            end

            p13:SetUnderwater(false)
        else
            if not SwimModule.Enabled then
                local v54 = v18 - HumanoidRootPart.Position.Y
                local FloatDepth = Configuration:GetAttribute("FloatDepth")

                if FloatDepth + Configuration:GetAttribute("DiveDepth") + 1 < v54 and v54 < 16 and Sea.SurfaceAt(HumanoidRootPart.Position) then
                    HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + Vector3.new(0, v54 - FloatDepth, 0)
                    HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    SwimModule:Start()
                end
            end

            if not v20 then
                local SwimZone = p13.SwimZone

                if SwimZone then
                    local Enabled = SwimModule.Enabled
                    local v56 = -HumanoidRootPart.AssemblyLinearVelocity.Y
                    local v57 = SwimZone:findPoint(HumanoidRootPart.CFrame * v1)
                    local v58 = SwimZone:findPoint(HumanoidRootPart.CFrame * v2)
                    local v59 = SwimZone:findPoint(HumanoidRootPart.CFrame * v3)
                    local v60 = SwimZone:findPoint(workspace.CurrentCamera.CFrame.Position)

                    local function getOut() -- line: 401
                        -- upvalues: TouchEnabled (copy), v20 (ref), SwimModule (copy)
                        if not TouchEnabled then
                            SwimModule:GetOut()
                            SwimModule:Stop()

                            return
                        end

                        for _ = 1, 20 do
                            SwimModule:GetOut()
                            SwimModule:Stop()
                        end

                        v20 = true
                        task.wait(0.25)
                        v20 = false
                    end

                    local v61 = jumpHeld() or v23

                    if v61 and v58 and (SwimModule.Enabled or HumanoidRootPart.Position.Y < v18) then
                        v22 = false
                        t4 = nil
                        getOut()
                    end

                    if v22 then
                        v22 = false

                        if SwimModule.Enabled and v58 then
                            t4 = nil
                            getOut()
                        end
                    end

                    if not v57 or not v58 then
                        if v57 or v58 then
                            if not v57 and v58 then
                                SwimModule:ClearAntiGrav()
                                v19 = true
                            end
                        else
                            SwimModule:Stop()
                        end
                    else
                        SwimModule:Start()

                        if v19 then
                            SwimModule:CreateAntiGrav()
                            v19 = false
                        end
                    end

                    if TouchEnabled and SwimModule.Enabled then
                        holdJumpButton()
                    end

                    local v62 = Humanoid.FloorMaterial ~= Enum.Material.Air or Humanoid.Sit

                    if not SwimModule.Enabled and (not v58 or v62) then
                        if v62 then
                            v28 = false
                        end
                    else
                        v28 = true
                    end

                    if v28 then
                        if Humanoid.MoveDirection.Magnitude > 0 then
                            local v64 = n1

                            n1 = math.max(v64 - p21 / 12, 0)
                        end
                    else
                        local v66 = n1

                        n1 = math.min(v66 + p21 / 5, 1)
                    end

                    setFrozen(v28 and n1 <= 0)
                    showPier(SwimModule.Enabled)

                    if Character:GetAttribute("Swimming") ~= SwimModule.Enabled then
                        Character:SetAttribute("Swimming", SwimModule.Enabled)
                    end

                    local FloatDepth = Configuration:GetAttribute("FloatDepth")

                    if SwimModule.Enabled and not Enabled and v56 > 8 then
                        playSplash(HumanoidRootPart, v56)
                    end

                    if SwimModule.Enabled and not Enabled and v56 > 12 and not v61 then
                        local v69 = math.clamp(v56 / 25, 0.75, Configuration:GetAttribute("DiveDepth"))

                        t4 = {
                            started = os.clock(),
                            duration = v69 * 0.35 + 0.6,
                            depth = v69,
                            fromDepth = v18 - HumanoidRootPart.Position.Y
                        }
                    end

                    if t4 and not SwimModule.Enabled then
                        t4 = nil
                    end

                    if t4 then
                        local v70 = (os.clock() - t4.started) / t4.duration

                        if v70 >= 1 then
                            t4 = nil
                        else
                            local v73 = FloatDepth + (t4.fromDepth - FloatDepth) * (1 - v70) + t4.depth * math.sin(3.141592653589793 * v70)

                            HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + Vector3.new(0, v18 - v73 - HumanoidRootPart.Position.Y, 0)

                            local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity

                            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z)
                        end
                    end

                    if SwimModule.Enabled and not t4 then
                        local v75 = v18 - HumanoidRootPart.Position.Y

                        if FloatDepth < v75 then
                            local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
                            local v77 = math.max(AssemblyLinearVelocity.Y, 0, (v75 - FloatDepth) * 10)

                            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, v77, AssemblyLinearVelocity.Z)
                        end
                    end

                    if SwimModule.Enabled then
                        local MoveDirection = Humanoid.MoveDirection
                        local v78 = Vector3.new(MoveDirection.X, 0, MoveDirection.Z)
                        local v79 = if v78.Magnitude > 0.01 then v78.Unit * Humanoid.WalkSpeed else Vector3.new(0, 0, 0)
                        local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
                        local v82 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z):Lerp(v79, 1 - math.exp(p21 * -10))

                        HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(v82.X, AssemblyLinearVelocity.Y, v82.Z)
                    end

                    local VectorForce = HumanoidRootPart:FindFirstChildOfClass("VectorForce")

                    if VectorForce then
                        if v61 then
                            VectorForce.Force = Vector3.new(0, v17 * Configuration:GetAttribute("CharDensityUp"), 0)
                        elseif Humanoid.MoveDirection.Magnitude == 0 then
                            if v59 then
                                VectorForce.Force = Vector3.new(0, v17 * Configuration:GetAttribute("CharDensity"), 0)
                            end
                        else
                            VectorForce.Force = Vector3.new(0, v17, 0)
                        end
                    end

                    p13:SetUnderwater(SwimModule.Enabled and v60 and Configuration:GetAttribute("UnderwaterLighting") == true)
                end
            end
        end
    end

    p13.SwimCleanup = function() -- line: 529
        -- upvalues: p13 (copy), connection (ref), v24 (ref), connection2 (ref), UIScale (ref), v26 (ref), tween (ref), v29 (ref)
        if v29 ~= false then
            v29 = false
            p13.Controllers.Character:Unfreeze()
        end

        if connection2 then
            connection2:Disconnect()
            connection2 = nil
        end

        if tween then
            tween:Cancel()
            tween = nil
        end

        if UIScale and v26 then
            UIScale.Scale = v26
        end

        if v24 then
            v24.Visible = false
        end

        if connection then
            connection:Disconnect()
            connection = nil
        end
    end

    table.insert(p13.SwimConnections, RunService.Heartbeat:Connect(step))
    table.insert(p13.SwimConnections, Humanoid.Died:Connect(function() -- line: 551
        -- upvalues: p13 (copy)
        p13:Unbind()
    end))
end

function t3.Init(p22) -- line: 556
    -- upvalues: CollectionService (copy)
    p22.DryParts = CollectionService:GetTagged("dry_parts")

    local function refreshDry() -- line: 558
        -- upvalues: p22 (copy), CollectionService (copy)
        p22.DryParts = CollectionService:GetTagged("dry_parts")
    end

    CollectionService:GetInstanceAddedSignal("dry_parts"):Connect(refreshDry)
    CollectionService:GetInstanceRemovedSignal("dry_parts"):Connect(refreshDry)
    p22:RebuildZone()
    CollectionService:GetInstanceAddedSignal("water_parts"):Connect(function() -- line: 564
        -- upvalues: p22 (copy)
        p22:RebuildZone()
    end)
    CollectionService:GetInstanceRemovedSignal("water_parts"):Connect(function() -- line: 567
        -- upvalues: p22 (copy)
        p22:RebuildZone()
    end)
end

return t3
