-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Buttons = require(script:WaitForChild("Buttons"))
local Proximity = require(ReplicatedStorage.Shared.Modules.Interaction.Proximity)
local Device = require(ReplicatedStorage.Shared.Modules.Interaction.Device)
local ConsoleIcons = require(ReplicatedStorage.Shared.Utils.Text.ConsoleIcons)
local ProximityPromptConfig = require(ReplicatedStorage.Shared.Config.ProximityPromptConfig)
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Prompt = script:WaitForChild("Prompt")
local v1 = Device:Get()
local t1 = {}
local Mouse = LocalPlayer:GetMouse()
local t2 = nil
local Scale = Prompt:WaitForChild("Frame").Size.Y.Scale
local v2 = TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v3 = TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.In)
local t3 = {}

local function refreshBounds(p1, p2) -- line: 39
    -- upvalues: ProximityPromptConfig (copy), Scale (copy), t3 (copy)
    local v4, v5, v6 = ProximityPromptConfig.CardBounds(ProximityPromptConfig.ClassFor(p2), ProximityPromptConfig.Viewport())

    t3[p1] = {
        Reference = v4 / Scale,
        Lower = v5 / Scale,
        Upper = v6 / Scale
    }
end

local function getScreenGui() -- line: 49
    -- upvalues: PlayerGui (copy)
    local ProximityPrompts = PlayerGui:FindFirstChild("ProximityPrompts")

    if ProximityPrompts then
        return ProximityPrompts
    end

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "ProximityPrompts"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = PlayerGui

    return ScreenGui
end

local function disconnect(p3) -- line: 62
    if p3 then
        p3:Disconnect()
    end
end

local connection

local function refreshAllBounds() -- line: 70
    -- upvalues: t1 (copy), refreshBounds (copy)
    for v7, v8 in pairs(t1) do
        refreshBounds(v7, v8)
    end
end

local function bindViewport() -- line: 76
    -- upvalues: t1 (copy), refreshBounds (copy), connection (ref), refreshAllBounds (copy)
    local connection2 = connection

    if connection2 then
        connection2:Disconnect()
    end

    connection = nil

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refreshAllBounds)

        for v9, v10 in pairs(t1) do
            refreshBounds(v9, v10)
        end
    end
end

local function getKeyString(p4) -- line: 89
    -- upvalues: Buttons (copy)
    for v11, v12 in pairs(Buttons) do
        if v12 == p4 then
            return v11
        end
    end

    return nil
end

local function buttonImage(p5) -- line: 98
    -- upvalues: ConsoleIcons (copy), v1 (ref)
    if v1 == "Mobile" then
        return "rbxassetid://87424993255332"
    end

    local v13 = v1 == "Console"
    local v14, v15

    if v13 then
        v14 = ConsoleIcons.Get(p5.GamepadKeyCode)
        v15 = v14 == ""
    end

    return if v13 and not v15 then v14 else nil
end

local function applyDevice(p6, p7) -- line: 113
    -- upvalues: Buttons (copy), ConsoleIcons (copy), v1 (ref)
    local v16 = v1 == "Mobile"
    local TextButton = p6:FindFirstChild("TextButton")

    if TextButton then
        TextButton.Visible = v16
    end

    p6.Active = v16

    local Frame = p6:FindFirstChild("Frame")
    local ButtonText = Frame and Frame:FindFirstChild("ButtonText")

    if not ButtonText then
        return
    end

    local ButtonIcon = Frame:FindFirstChild("ButtonIcon")

    if not ButtonIcon then
        ButtonIcon = Instance.new("ImageLabel")
        ButtonIcon.Name = "ButtonIcon"
        ButtonIcon.BackgroundTransparency = 1
        ButtonIcon.Size = ButtonText.Size
        ButtonIcon.Position = ButtonText.Position
        ButtonIcon.AnchorPoint = ButtonText.AnchorPoint
        ButtonIcon.ZIndex = ButtonText.ZIndex
        ButtonIcon.Parent = Frame
    end

    local v17

    if v1 == "Mobile" then
        v17 = "rbxassetid://87424993255332"
    else
        local v18 = v1 == "Console"
        local v19

        if v18 then
            v17 = ConsoleIcons.Get(p7.GamepadKeyCode)
            v19 = v17 == ""
        end

        if not v18 or v19 then
            v17 = nil
        end
    end

    ButtonIcon.Image = v17 or ""
    ButtonIcon.ScaleType = Enum.ScaleType.Fit
    ButtonIcon.Visible = v17 ~= nil

    local KeyboardKeyCode = p7.KeyboardKeyCode
    local v20 = false
    local v21

    for v22, v23 in pairs(Buttons) do
        if v23 == KeyboardKeyCode then
            v21 = v22
            v20 = true
            break
        end
    end

    if not v20 then
        v21 = nil
    end

    ButtonText.Text = v21 or ""
    ButtonText.Visible = v17 == nil
end

Device:Listen(function(p8) -- line: 147
    -- upvalues: v1 (ref), t1 (copy), applyDevice (copy)
    v1 = p8

    for v24, v25 in pairs(t1) do
        applyDevice(v24, v25)
    end
end)

local function updateProgress(p9, p10, p11, p12) -- line: 154
    local Frame = p11 and p11:FindFirstChild("Frame")
    local ProgressBar = Frame and Frame:FindFirstChild("ProgressBar")

    if p10.Parent and ProgressBar and not (p10.HoldDuration <= 0) then
        local v28 = (math.clamp(tick(), p9, p9 + p10.HoldDuration) - p9) / p10.HoldDuration

        ProgressBar.Size = UDim2.new(1, 0, v28, 0)

        if v28 >= 1 then
            ProgressBar.Size = UDim2.new(1, 0, 0, 0)

            if p12 then
                p12:Disconnect()
            end
        end

        return
    end

    if p12 then
        p12:Disconnect()
    end
end

local function promptWorldPosition(p13) -- line: 172
    local Adornee = p13.Adornee

    if Adornee then
        if Adornee:IsA("Attachment") then
            return Adornee.WorldPosition
        end

        if Adornee:IsA("BasePart") then
            return Adornee.Position
        end

        if Adornee:IsA("Model") then
            return Adornee:GetBoundingBox().Position
        end
    end

    return nil
end

local v29

local function stepSizes() -- line: 191
    -- upvalues: ProximityPromptConfig (copy), t3 (copy), promptWorldPosition (copy)
    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        local Y = CurrentCamera.ViewportSize.Y

        if not (Y <= 0) then
            local v31 = math.tan(math.rad(CurrentCamera.FieldOfView) * 0.5)
            local CFramePosition, LookVector = CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector

            for v32, v33 in pairs(t3) do
                local v34 = promptWorldPosition(v32)

                if v34 then
                    local v35 = (v34 - CFramePosition):Dot(LookVector)

                    if v35 > 0.5 then
                        local v37 = math.clamp(v33.Reference * (ProximityPromptConfig.ReferenceDepth / v35), v33.Lower, v33.Upper) * 2 * v35 * v31 / Y

                        v32.Size = UDim2.fromScale(v37, v37)
                    end
                end
            end
        end
    end
end

local function bindSizing() -- line: 222
    -- upvalues: RunService (copy), t3 (copy), v29 (ref), stepSizes (copy)
    if next(t3) ~= nil then
        v29 = v29 or RunService.RenderStepped:Connect(stepSizes)

        return
    end

    local v38 = v29

    if v38 then
        v38:Disconnect()
    end

    v29 = nil
end

local function promptUnderMouse() -- line: 234
    -- upvalues: t1 (copy), Mouse (copy), promptWorldPosition (copy)
    local CurrentCamera = workspace.CurrentCamera
    local v39 = Mouse and Mouse.UnitRay

    if not (v39 and CurrentCamera) then
        return nil, nil
    end

    local RightVector, UpVector = CurrentCamera.CFrame.RightVector, CurrentCamera.CFrame.UpVector
    local v40, v41
    local n1 = 1e999

    for v42, v43 in pairs(t1) do
        if v43.Parent and v43.Enabled and v42.Parent then
            local v44 = promptWorldPosition(v42)

            if v44 then
                local v45 = (v44 - v39.Origin):Dot(v39.Direction)

                if v45 > 0 and v45 < n1 then
                    local v46 = v44 - (v39.Origin + v39.Direction * v45)
                    local v47 = v42.Size.Y.Scale * 0.5 * 0.5

                    if math.abs((v46:Dot(RightVector))) <= v47 and math.abs((v46:Dot(UpVector))) <= v47 then
                        n1 = v45
                        v40 = v43
                        v41 = v42
                    end
                end
            end
        end
    end

    return v40, v41
end

Proximity.PointerOverPrompt = function() -- line: 263
    -- upvalues: promptUnderMouse (copy)
    return promptUnderMouse() ~= nil
end

local function endMouseHold() -- line: 267
    -- upvalues: t2 (ref)
    local t4 = t2

    if not t4 then
        return
    end

    t2 = nil

    local Progress = t4.Progress

    if Progress then
        Progress:Disconnect()
    end

    if t4.Prompt.Parent then
        t4.Prompt:InputHoldEnd()
    end

    local v50 = t4.UI.Parent and t4.UI:FindFirstChild("Frame")
    local ProgressBar = v50 and v50:FindFirstChild("ProgressBar")

    if ProgressBar then
        ProgressBar.Size = UDim2.new(1, 0, 0, 0)
    end
end

local function beginMouseHold(p14, p15) -- line: 287
    -- upvalues: RunService (copy), t2 (ref), updateProgress (copy), endMouseHold (copy)
    endMouseHold()

    local t5 = {
        Progress = nil,
        Prompt = p14,
        UI = p15
    }

    t2 = t5
    p14:InputHoldBegin()

    if not (p14.HoldDuration > 0) then
        return
    end

    local v51 = tick()
    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 299
        -- upvalues: p14 (copy), p15 (copy), t5 (copy), v51 (copy), connection (ref), t2 (ref), updateProgress (copy)
        if t2 == t5 then
            updateProgress(v51, p14, p15, connection)
        else
            local connection2 = connection

            if connection2 then
                connection2:Disconnect()
            end
        end
    end)
    t5.Progress = connection
end

local function createPrompt(p16, p17) -- line: 311
    -- upvalues: RunService (copy), TweenService (copy), UserInputService (copy), Proximity (copy), Prompt (copy), t1 (copy), t2 (ref), v2 (copy), v3 (copy), t3 (copy), refreshBounds (copy), applyDevice (copy), updateProgress (copy), v29 (ref), stepSizes (copy), endMouseHold (copy)
    local clone = Prompt:Clone()

    clone.Enabled = true
    clone.Adornee = p16.Parent
    refreshBounds(clone, p16)
    stepSizes()

    if next(t3) ~= nil then
        v29 = v29 or RunService.RenderStepped:Connect(stepSizes)
    else
        local v52 = v29

        if v52 then
            v52:Disconnect()
        end

        v29 = nil
    end

    Proximity.RegisterFrame(p16, clone:WaitForChild("Frame"))

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0
    UIScale.Parent = clone.Frame
    clone.Parent = p17
    t1[clone] = p16
    applyDevice(clone, p16)
    clone:WaitForChild("Frame"):WaitForChild("Content")
    clone.Frame.Content:WaitForChild("ActionText").RichText = true
    clone.Frame.Content.ActionText.Text = p16.ActionText
    clone.Frame.Content:WaitForChild("ObjectText").RichText = true
    clone.Frame.Content.ObjectText.Text = p16.ObjectText

    local connection = p16:GetPropertyChangedSignal("ActionText"):Connect(function() -- line: 339
        -- upvalues: p16 (copy), clone (copy)
        clone.Frame.Content.ActionText.Text = p16.ActionText
    end)
    local connection2 = p16:GetPropertyChangedSignal("ObjectText"):Connect(function() -- line: 343
        -- upvalues: p16 (copy), clone (copy)
        clone.Frame.Content.ObjectText.Text = p16.ObjectText
    end)
    local connection3 = p16:GetPropertyChangedSignal("KeyboardKeyCode"):Connect(function() -- line: 347
        -- upvalues: p16 (copy), clone (copy), applyDevice (copy)
        applyDevice(clone, p16)
    end)
    local connection4 = p16:GetPropertyChangedSignal("GamepadKeyCode"):Connect(function() -- line: 351
        -- upvalues: p16 (copy), clone (copy), applyDevice (copy)
        applyDevice(clone, p16)
    end)

    TweenService:Create(UIScale, v2, {
        Scale = 1
    }):Play()

    local connection5 = p16.Triggered:Connect(function() -- line: 357
        -- upvalues: p16 (copy), clone (copy), TweenService (copy)
        if p16.HoldDuration == 0 then
            clone.Frame.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
            TweenService:Create(clone.Frame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                BackgroundColor3 = Color3.new(0, 0, 0)
            }):Play()
        end
    end)
    local connection6, connection7
    local connection8 = p16.PromptButtonHoldBegan:Connect(function() -- line: 370
        -- upvalues: p16 (copy), clone (copy), connection6 (ref), connection7 (ref), RunService (copy), TweenService (copy), updateProgress (copy)
        local connection = connection6

        if connection then
            connection:Disconnect()
        end

        local connection2 = connection7

        if connection2 then
            connection2:Disconnect()
        end

        local v53 = tick()
        local connection3

        connection3 = RunService.RenderStepped:Connect(function() -- line: 376
            -- upvalues: v53 (copy), connection3 (ref), p16 (copy), clone (copy), updateProgress (copy)
            updateProgress(v53, p16, clone, connection3)
        end)
        connection6 = connection3

        local connection4

        connection4 = p16.PromptButtonHoldEnded:Connect(function() -- line: 382
            -- upvalues: connection3 (ref), connection4 (ref), clone (copy), TweenService (copy)
            local connection = connection3

            if connection then
                connection:Disconnect()
            end

            local connection2 = connection4

            if connection2 then
                connection2:Disconnect()
            end

            TweenService:Create(clone.Frame.ProgressBar, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                BackgroundTransparency = 1
            }):Play()
            task.wait(0.25)

            if clone and clone:FindFirstChild("Frame") then
                clone.Frame.ProgressBar.BackgroundTransparency = 0.5
                clone.Frame.ProgressBar.Size = UDim2.new(1, 0, 0, 0)
            end
        end)
        connection7 = connection4
    end)
    local v54, connection9, connection10, connection11

    local function endTouchHold() -- line: 410
        -- upvalues: p16 (copy), clone (copy), connection9 (ref), connection10 (ref), connection11 (ref)
        if not connection10 then
            return
        end

        local connection = connection9

        if connection then
            connection:Disconnect()
        end

        local connection2 = connection10

        if connection2 then
            connection2:Disconnect()
        end

        local connection3 = connection11

        if connection3 then
            connection3:Disconnect()
        end

        connection9 = nil
        connection10 = nil
        connection11 = nil

        if p16.Parent then
            p16:InputHoldEnd()
        end

        local Frame = clone:FindFirstChild("Frame")
        local ProgressBar = Frame and Frame:FindFirstChild("ProgressBar")

        if ProgressBar then
            ProgressBar.Size = UDim2.new(1, 0, 0, 0)
        end
    end

    local connection12 = clone.TextButton.InputBegan:Connect(function(p18) -- line: 430
        -- upvalues: v54 (ref)
        if p18.UserInputType == Enum.UserInputType.Touch then
            v54 = p18
        end
    end)
    local connection13 = clone.TextButton.MouseButton1Down:Connect(function() -- line: 436
        -- upvalues: p16 (copy), clone (copy), v54 (ref), connection9 (ref), connection10 (ref), connection11 (ref), endTouchHold (copy), RunService (copy), UserInputService (copy), updateProgress (copy)
        endTouchHold()
        p16:InputHoldBegin()

        local v55 = tick()

        if p16.HoldDuration > 0 then
            local connection

            connection = RunService.RenderStepped:Connect(function() -- line: 444
                -- upvalues: v55 (copy), connection (ref), p16 (copy), clone (copy), updateProgress (copy)
                updateProgress(v55, p16, clone, connection)
            end)
            connection9 = connection
        end

        connection10 = clone.TextButton.MouseButton1Up:Connect(endTouchHold)
        connection11 = UserInputService.InputEnded:Connect(function(p19) -- line: 451
            -- upvalues: v54 (ref), endTouchHold (copy)
            if p19 == v54 then
                endTouchHold()
            end
        end)
    end)

    p16.PromptHidden:Wait()

    if t2 and t2.Prompt == p16 then
        endMouseHold()
    end

    local tween = TweenService:Create(UIScale, v3, {
        Scale = 0
    })

    tween:Play()
    tween.Completed:Wait()
    t1[clone] = nil
    t3[clone] = nil

    if next(t3) ~= nil then
        v29 = v29 or RunService.RenderStepped:Connect(stepSizes)
    else
        local v56 = v29

        if v56 then
            v56:Disconnect()
        end

        v29 = nil
    end

    endTouchHold()
    clone:Destroy()
    Proximity.RegisterFrame(p16, nil)

    if connection5 then
        connection5:Disconnect()
    end

    if connection8 then
        connection8:Disconnect()
    end

    local connection14 = connection6

    if connection14 then
        connection14:Disconnect()
    end

    local connection15 = connection7

    if connection15 then
        connection15:Disconnect()
    end

    if connection12 then
        connection12:Disconnect()
    end

    if connection13 then
        connection13:Disconnect()
    end

    if connection then
        connection:Disconnect()
    end

    if connection2 then
        connection2:Disconnect()
    end

    if connection3 then
        connection3:Disconnect()
    end

    if connection4 then
        connection4:Disconnect()
    end
end

local function onLoad() -- line: 486
    -- upvalues: ProximityPromptService (copy), UserInputService (copy), PlayerGui (copy), v1 (ref), t1 (copy), refreshBounds (copy), connection (ref), refreshAllBounds (copy), bindViewport (copy), promptUnderMouse (copy), endMouseHold (copy), beginMouseHold (copy), createPrompt (copy)
    local connection2 = connection

    if connection2 then
        connection2:Disconnect()
    end

    connection = nil

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera then
        connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(refreshAllBounds)

        for v57, v58 in pairs(t1) do
            refreshBounds(v57, v58)
        end
    end

    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(bindViewport)
    UserInputService.InputBegan:Connect(function(p20, p21) -- line: 490
        -- upvalues: v1 (ref), promptUnderMouse (copy), beginMouseHold (copy)
        if not p21 and p20.UserInputType == Enum.UserInputType.MouseButton1 and v1 ~= "Mobile" then
            local v59, v60 = promptUnderMouse()

            if v59 and v60 then
                beginMouseHold(v59, v60)
            end
        end
    end)
    UserInputService.InputEnded:Connect(function(p22) -- line: 504
        -- upvalues: endMouseHold (copy)
        if p22.UserInputType == Enum.UserInputType.MouseButton1 then
            endMouseHold()
        end
    end)
    ProximityPromptService.PromptShown:Connect(function(p23) -- line: 510
        -- upvalues: PlayerGui (copy), createPrompt (copy)
        if p23.Style ~= Enum.ProximityPromptStyle.Default and p23.Name ~= "DistanceProximity" then
            local ProximityPrompts = PlayerGui:FindFirstChild("ProximityPrompts")

            if not ProximityPrompts then
                ProximityPrompts = Instance.new("ScreenGui")
                ProximityPrompts.Name = "ProximityPrompts"
                ProximityPrompts.ResetOnSpawn = false
                ProximityPrompts.Parent = PlayerGui
            end

            createPrompt(p23, ProximityPrompts)
        end
    end)
end

onLoad()
