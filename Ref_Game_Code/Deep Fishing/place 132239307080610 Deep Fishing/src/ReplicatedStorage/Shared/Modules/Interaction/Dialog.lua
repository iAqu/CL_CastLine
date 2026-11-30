-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

game:GetService("UserInputService")

local ContextActionService = game:GetService("ContextActionService")
local v1 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local Interpolation = require(ReplicatedStorage.Shared.Utils.Common.Interpolation)
local ConsoleIcons = require(ReplicatedStorage.Shared.Utils.Text.ConsoleIcons)
local GenerateGUID = require(ReplicatedStorage.Shared.Utils.Common.GenerateGUID)
local Proximity = require(ReplicatedStorage.Shared.Modules.Interaction.Proximity)
local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local Device = require(ReplicatedStorage.Shared.Modules.Interaction.Device)
local t1 = {
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonB,
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.ButtonY,
    Enum.KeyCode.DPadDown
}

local function count(p1, p2) -- line: 22
    for _, v2 in pairs(p1) do
        p2(v2)
    end
end

local function split(p3) -- line: 28
    return p3:split("")
end

local function getCharacter() -- line: 32
    -- upvalues: Players (copy)
    return Players.LocalPlayer.Character or Players.LocalPlayer.CharacterAdded:Wait()
end

local function getNameplates(p4) -- line: 36
    local t2 = {}

    for _, v3 in { "Icon", "Title" } do
        local v4 = p4:FindFirstChild(v3)
        local BillboardGui = v4 and v4:FindFirstChildWhichIsA("BillboardGui")

        if BillboardGui then
            table.insert(t2, BillboardGui)
        end
    end

    return t2
end

local function getNeckMotor(p5) -- line: 48
    local Head = p5:FindFirstChild("Head")
    local Neck = Head and Head:FindFirstChild("Neck")

    return if Neck and Neck:IsA("Motor6D") then Neck else nil
end

local t3 = {}

t3.__index = t3

local t4 = {}

function t3.New(p6) -- line: 62
    -- upvalues: Players (copy), Device (copy), getNameplates (copy), t3 (copy)
    local self = setmetatable({}, t3)

    p6:WaitForChild("Head")
    self.NPC = p6

    local Head = p6:FindFirstChild("Head")
    local Neck = Head and Head:FindFirstChild("Neck")

    self.Neck = if not (Neck and Neck:IsA("Motor6D")) then nil else Neck
    self.Nameplates = getNameplates(p6)
    self.Proximity = nil
    self.SoundCounter = 0
    self.Conversation = 0
    self.Choices = 0
    self.Answered = -1
    self.Binds = {}
    self.Billboards = {}
    self.Selections = {}
    self.Instances = {}
    self.TempInstances = {}
    self.TempConnections = {}
    self.Connections = {}
    self.Default = {
        HeaderText = "",
        NeckC0 = if self.Neck then CFrame.new(self.Neck.C0.Position) else nil
    }
    self.Billboards.Selection = script.Selection:Clone()
    self.Billboards.Selection.Enabled = false
    self.Billboards.Selection.Parent = Players.LocalPlayer.PlayerGui
    table.insert(self.Instances, self.Billboards.Selection)
    self.Device = Device:Get()

    local Content = self.Billboards.Selection.Content

    table.insert(self.Connections, Device:Listen(function(p7) -- line: 95
        -- upvalues: self (copy), Content (copy)
        self.Device = p7

        local v7 = p7 == "Mobile"

        Content.UIScale.Scale = v7 and 1 or 0.8
        Content.Position = UDim2.fromScale(0.85, v7 and 0.5 or 0.6)
        self:UpdateControllerBinds()
    end))

    return self
end

function t3.BindControllerButton(p8, p9, p10) -- line: 106
    -- upvalues: ContextActionService (copy), GenerateGUID (copy)
    local v8 = "DialogSelection_" .. GenerateGUID()

    ContextActionService:BindActionAtPriority(v8, function(_, p12) -- line: 108
        -- upvalues: p10 (copy)
        if p12 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass
        end

        p10()

        return Enum.ContextActionResult.Sink
    end, false, Enum.ContextActionPriority.High.Value, p9)
    table.insert(p8.Binds, {
        KeyCode = p9,
        Action = v8
    })

    return p8
end

function t3.UnbindControllerButtons(p13) -- line: 123
    -- upvalues: ContextActionService (copy)
    for _, v9 in pairs(p13.Binds) do
        ContextActionService:UnbindAction(v9.Action)
    end

    p13.Binds = {}

    return p13
end

function t3.UpdateControllerBinds(p14) -- line: 131
    -- upvalues: ConsoleIcons (copy)
    p14:UnbindControllerButtons()

    local v10 = p14.Device == "Console"
    local Enabled = p14.Billboards.Selection.Enabled

    local function apply(p15, p16, p17) -- line: 137
        -- upvalues: p14 (copy), Enabled (copy), v10 (copy), ConsoleIcons (copy)
        local Console = p15.Content.Console
        local v11 = v10 and p16 ~= nil

        Console.Visible = v11

        if not v11 then
            return
        end

        Console.ButtonIcon.Image = ConsoleIcons.Get(p16)
        Console.ButtonIcon.ScaleType = Enum.ScaleType.Fit

        if Enabled then
            p14:BindControllerButton(p16, function() -- line: 147
                -- upvalues: p17 (copy), p14 (copy)
                p14:TriggerSelection(p17)
            end)
        end
    end

    if p14.ConfirmData then
        for _, v12 in ipairs(p14.ConfirmData) do
            apply(v12.Frame, v12.KeyCode, v12)
        end
    else
        for _, v13 in ipairs(p14.Selections) do
            if v13.Shown ~= false then
                apply(v13.Frame, v13.Button, v13)
            end
        end
    end
end

function t3.TriggerSelection(p18, p19) -- line: 167
    if #p18.TempConnections == 0 or p18.Answered == p18.Choices then
        return
    end

    p18.Answered = p18.Choices

    local Conversation = p18.Conversation

    p18:CleanTemp()
    p18.Billboards.Selection.Enabled = false

    local v14 = false

    local function v15() -- line: 176
        -- upvalues: p18 (copy), p19 (copy), v14 (ref)
        v14 = p19.Callback(p18) == true
    end

    local ok, result = pcall(v15)

    if not ok then
        warn(string.format("Dialog selection %s failed: %s", tostring(p19.Text), (tostring(result))))
    end

    if not v14 then
        task.wait(2)

        if p18.Conversation == Conversation then
            p18:Close()
        end
    end
end

function t3.SetNameplatesEnabled(p20, p21) -- line: 190
    for _, v16 in p20.Nameplates do
        v16.Enabled = p21
    end
end

function t3.AddHeader(p22, p23) -- line: 196
    p22.Default.HeaderText = p23.Text
    p22.Billboards.Header = script.Header:Clone()
    p22.Billboards.Header.Enabled = false
    p22.Billboards.Header.Parent = p22.NPC.Head
    table.insert(p22.Instances, p22.Billboards.Header)

    return p22
end

function t3.AddProximity(p24, p25) -- line: 205
    -- upvalues: Proximity (copy)
    p24.Proximity = Proximity.Create(function() -- line: 206
    end, p25)
    p24:ConnectProximity()

    return p24
end

function t3.AddSelection(p26, p27) -- line: 211
    -- upvalues: TweenService (copy), v1 (copy)
    local t8 = {
        Index = #p26.Selections + 1,
        Text = p27.Text,
        Callback = p27.Callback,
        Button = p27.Button,
        Visible = p27.Visible,
        Frame = p26.Billboards.Selection.Content.Template:Clone()
    }

    t8.Frame.Name = tostring(t8.Index)
    t8.Frame.Number.Text = tostring(t8.Index) .. "."
    t8.Frame.Parent = p26.Billboards.Selection.Content
    t8.Frame.LayoutOrder = t8.Index
    t8.Frame.Visible = false

    local TextButton = t8.Frame.Content.TextButton
    local Content = t8.Frame.Content

    t8.HomePosition = Content.Position

    local v17 = Content.Position + UDim2.fromScale(0.03, 0)

    table.insert(p26.Connections, TextButton.MouseEnter:Connect(function() -- line: 230
        -- upvalues: p26 (copy), Content (copy), v17 (copy), TweenService (copy), v1 (copy)
        if p26.Device ~= "Mobile" then
            TweenService:Create(Content, v1, {
                Position = v17
            }):Play()
        end
    end))
    table.insert(p26.Connections, TextButton.MouseLeave:Connect(function() -- line: 236
        -- upvalues: t8 (copy), Content (copy), TweenService (copy), v1 (copy)
        TweenService:Create(Content, v1, {
            Position = t8.HomePosition
        }):Play()
    end))
    table.insert(p26.Selections, t8.Index, t8)

    return p26
end

function t3.ConnectProximity(p28) -- line: 244
    if not p28.Proximity or not p28.Proximity.Instance then
        return p28
    end

    table.insert(p28.Connections, p28.Proximity.Instance.Triggered:Connect(function(p29) -- line: 247
        -- upvalues: p28 (copy)
        p28:OnTriggered(p29)
    end))
    table.insert(p28.Connections, p28.Proximity.Instance.PromptHidden:Connect(function() -- line: 252
        -- upvalues: p28 (copy)
        if p28.Proximity.Instance.Enabled then
            p28:CleanTemp()
            p28.Billboards.Selection.Enabled = false
        end
    end))

    return p28
end

function t3.Disconnect(p30) -- line: 263
    for _, v22 in pairs(p30.Connections) do
        v22:Disconnect()
    end

    p30.Connections = {}
end

function t3.WatchWalkAway(p31) -- line: 270
    -- upvalues: Players (copy), RunService (copy)
    local v23 = p31.Proximity.Instance.MaxActivationDistance * 1.5
    local HumanoidRootPart = p31.NPC.HumanoidRootPart
    local Conversation = p31.Conversation

    table.insert(p31.TempConnections, RunService.Heartbeat:Connect(function() -- line: 275
        -- upvalues: p31 (copy), v23 (copy), HumanoidRootPart (copy), Conversation (copy), Players (copy)
        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart2 = Character and Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart2 and (HumanoidRootPart2.Position - HumanoidRootPart.Position).Magnitude <= v23 then
            return
        end

        p31:CleanTemp()
        p31.Billboards.Selection.Enabled = false
        p31:Talk("Bye!")
        task.wait(2)

        if p31.Conversation == Conversation then
            p31:Close()
        end
    end))
end

function t3.OnTriggered(p32, _) -- line: 292
    -- upvalues: Proximity (copy), t4 (copy)
    if #p32.TempConnections > 0 then
        p32:CleanTemp()
        p32.Billboards.Selection.Enabled = false
    end

    p32.Conversation += 1

    local Conversation = p32.Conversation

    Proximity.SetEnabled(p32.Proximity.Instance, false)
    p32:SetNameplatesEnabled(false)
    t4[p32] = true
    p32:WatchWalkAway()
    p32:Talk(p32.Default.HeaderText)

    if p32.Conversation == Conversation then
        p32:ShowSelection()
    end
end

function t3.ShowSelection(p34) -- line: 312
    if #p34.TempConnections == 0 then
        return
    end

    p34.Billboards.Selection.Enabled = true
    p34.Choices += 1

    local n1 = 0

    for i = 1, #p34.Selections do
        local v26 = p34.Selections[i]
        local Frame = v26.Frame
        local v27 = true

        if v26.Visible then
            local Visible = v26.Visible
            local ok, result = pcall(Visible)

            if not ok then
                warn(string.format("Dialog selection %s Visible failed: %s", tostring(v26.Index), (tostring(result))))
            end

            v27 = ok and result == true
        end

        v26.Shown = v27

        if v27 then
            n1 += 1
            Frame.Number.Text = tostring(n1) .. "."

            local Text = v26.Text

            if type(Text) == "function" then
                local ok

                ok, Text = pcall(Text)

                if not ok or type(Text) ~= "string" then
                    Text = ""
                end
            end

            local v29 = ""

            Frame.Content.TextButton.Text = ""
            Frame.Content.Position = v26.HomePosition
            Frame.Visible = true
            task.spawn(function() -- line: 352
                -- upvalues: Frame (copy), Text (ref), v29 (ref)
                for i = 1, #Text do
                    if not Frame.Parent then
                        return
                    end

                    v29 ..= string.sub(Text, i, i)
                    Frame.Content.TextButton.Text = string.format("  [%s]", v29)
                    wait()
                end
            end)

            local TextButton = Frame.Content.TextButton

            table.insert(p34.TempConnections, TextButton.Activated:Connect(function() -- line: 364
                -- upvalues: p34 (copy), v26 (copy)
                p34:TriggerSelection(v26)
            end))
            table.insert(p34.TempConnections, TextButton.MouseButton1Up:Connect(function() -- line: 367
                -- upvalues: p34 (copy), v26 (copy)
                p34:TriggerSelection(v26)
            end))
            continue
        end

        Frame.Visible = false
    end

    p34:UpdateControllerBinds()
end

function t3.Confirm(p35, p36) -- line: 375
    -- upvalues: TweenService (copy), v1 (copy), t1 (copy)
    p35:WatchWalkAway()

    for _, v33 in pairs(p35.Selections) do
        v33.Frame.Visible = false
    end

    p35:Talk(p36.Text)

    local Options = p36.Options

    if not Options then
        Options = {}

        local t10 = {
            Text = "Yes",
            Callback = p36.OnYes
        }
        local t11 = {
            Text = "No",
            Callback = p36.OnNo or function(p37) -- line: 386
                p37:Talk("Alright!")
            end
        }

        Options[1] = t10
        Options[2] = t11
    end

    p35.Billboards.Selection.Enabled = true
    p35.Choices += 1

    local t12 = {}

    for v34, v35 in ipairs(Options) do
        local clone = p35.Billboards.Selection.Content.Template:Clone()

        clone.Name = "Confirm" .. tostring(v34)
        clone.Number.Text = tostring(v34) .. "."
        clone.LayoutOrder = v34
        clone.Content.TextButton.Text = ""
        clone.Visible = true
        clone.Parent = p35.Billboards.Selection.Content
        table.insert(p35.TempInstances, clone)

        local t13 = {
            Frame = clone,
            Callback = v35.Callback,
            KeyCode = t1[v34]
        }

        table.insert(t12, t13)

        local Text = v35.Text
        local v36 = ""

        task.spawn(function() -- line: 413
            -- upvalues: clone (copy), Text (copy), v36 (ref)
            for i = 1, #Text do
                if not clone.Parent then
                    return
                end

                v36 ..= string.sub(Text, i, i)
                clone.Content.TextButton.Text = string.format("  [%s]", v36)
                wait()
            end
        end)

        local Content = clone.Content
        local ContentPosition = Content.Position

        table.insert(p35.TempConnections, Content.TextButton.MouseEnter:Connect(function() -- line: 426
            -- upvalues: p35 (copy), Content (copy), ContentPosition (copy), TweenService (copy), v1 (copy)
            if p35.Device ~= "Mobile" then
                TweenService:Create(Content, v1, {
                    Position = ContentPosition + UDim2.fromScale(0.03, 0)
                }):Play()
            end
        end))
        table.insert(p35.TempConnections, Content.TextButton.MouseLeave:Connect(function() -- line: 432
            -- upvalues: Content (copy), ContentPosition (copy), TweenService (copy), v1 (copy)
            TweenService:Create(Content, v1, {
                Position = ContentPosition
            }):Play()
        end))
        table.insert(p35.TempConnections, Content.TextButton.Activated:Connect(function() -- line: 436
            -- upvalues: p35 (copy), t13 (copy)
            p35:TriggerSelection(t13)
        end))
        table.insert(p35.TempConnections, Content.TextButton.MouseButton1Up:Connect(function() -- line: 439
            -- upvalues: p35 (copy), t13 (copy)
            p35:TriggerSelection(t13)
        end))
    end

    p35.ConfirmData = t12
    p35:UpdateControllerBinds()

    return true
end

function t3.Talk(p38, p39) -- line: 450
    -- upvalues: GenerateGUID (copy), Sound (copy)
    local v42 = if type(p39) == "string" then p39:split("") else p39
    local v43 = GenerateGUID()

    p38.Billboards.Header.Frame.TextLabel:SetAttribute("UUID", v43)
    p38.Billboards.Header.Frame.TextLabel.Text = ""
    p38.Billboards.Header.Enabled = true

    for i = 1, #v42 do
        if not p38.Billboards.Header.Parent or p38.Billboards.Header.Frame.TextLabel:GetAttribute("UUID") ~= v43 then
            return
        end

        p38.SoundCounter = (p38.SoundCounter or 0) + 1

        if p38.SoundCounter % 3 == 0 then
            Sound.PlayRandomFromSoundGroup({
                Name = "Typing",
                Instance = p38.NPC:FindFirstChild("Head")
            })
        end

        p38.Billboards.Header.Frame.TextLabel.Text ..= v42[i]
        wait()
    end
end

function t3.SetHeadToOrigin(p40) -- line: 476
    -- upvalues: Interpolation (copy)
    if p40.Neck then
        task.spawn(Interpolation, 0.25, function(p41) -- line: 481
            -- upvalues: p40 (copy)
            p40.Neck.C0 = p40.Neck.C0:Lerp(p40.Default.NeckC0, p41)
        end)
    end
end

function t3.TrackHead(p42) -- line: 486
    -- upvalues: Players (copy), RunService (copy)
    if p42.Neck then
        local Head = (Players.LocalPlayer.Character or Players.LocalPlayer.CharacterAdded:Wait()):WaitForChild("Head")
        local NPC = p42.NPC
        local Head2, HumanoidRootPart = NPC.Head, NPC.HumanoidRootPart
        local Neck = p42.Neck
        local NeckC0 = p42.Default.NeckC0

        table.insert(p42.TempConnections, RunService.Heartbeat:Connect(function(p43) -- line: 505
            -- upvalues: Head (copy), Head2 (copy), HumanoidRootPart (copy), Neck (copy), NeckC0 (copy)
            local Unit = (Head.Position - Head2.Position).Unit
            local Unit2 = (HumanoidRootPart.CFrame.Rotation:Inverse() * Unit).Unit

            if (Vector3.new(0, 0, -1)):Dot(Unit2) > 0.2 then
                local v45 = NeckC0 * CFrame.lookAt(Vector3.new(0, 0, 0), Unit2)

                Neck.C0 = Neck.C0:Lerp(v45, p43 * 5)
            else
                Neck.C0 = Neck.C0:Lerp(NeckC0, p43 * 5)
            end
        end))
    end
end

function t3.Close(p44) -- line: 521
    -- upvalues: Proximity (copy), t4 (copy)
    t4[p44] = nil
    p44.Billboards.Selection.Enabled = false
    p44.Billboards.Header.Enabled = false
    Proximity.SetEnabled(p44.Proximity.Instance, true)
    p44:SetNameplatesEnabled(true)
end

function t3.CloseAll() -- line: 529
    -- upvalues: GenerateGUID (copy), t4 (copy)
    for v46 in pairs(t4) do
        v46:CleanTemp()

        local Header = v46.Billboards.Header

        if Header then
            Header.Frame.TextLabel:SetAttribute("UUID", GenerateGUID())
        end

        v46:Close()
    end
end

function t3.AnyActive() -- line: 540
    -- upvalues: t4 (copy)
    for v47 in pairs(t4) do
        if v47.NPC and v47.NPC:IsDescendantOf(workspace) then
            return true
        end
    end

    return false
end

function t3.DestroyInstances(p45) -- line: 549
    for _, v48 in pairs(p45.Instances) do
        v48:Destroy()
    end

    p45.Instances = {}
end

function t3.CleanTemp(p46) -- line: 556
    for _, v49 in pairs(p46.TempInstances) do
        v49:Destroy()
    end

    p46.TempInstances = {}

    for _, v50 in pairs(p46.TempConnections) do
        if v50.Connected then
            v50:Disconnect()
        end
    end

    p46.TempConnections = {}
    p46.ConfirmData = nil
    p46:UnbindControllerButtons()
    p46:SetHeadToOrigin()
end

function t3.Clean(p47) -- line: 572
    -- upvalues: Proximity (copy), t4 (copy)
    p47:CleanTemp()
    p47:Disconnect()
    p47:SetHeadToOrigin()
    p47:DestroyInstances()
    t4[p47] = nil
    Proximity.SetEnabled(p47.Proximity.Instance, true)
    p47:SetNameplatesEnabled(true)
end

return t3
