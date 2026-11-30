-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local t1 = {
    High = 1,
    Medium = 0.6,
    Low = 0.35
}
local t2 = {
    Part = false,
    Label = false,
    OfflineFrame = false,
    OfflineLabel = false,
    Active = false,
    Connections = false,
    Thread = false,
    LastFire = 0,
    Bound = false,
    RollUntil = 0,
    Roll = false,
    PlayEffect = function(p1, p2, p3) -- PlayEffect | line: 29
        -- upvalues: Players (copy), Debris (copy), SoundService (copy)
        local Character = Players.LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if not HumanoidRootPart then
            return
        end

        local clone = p1.Prefabs.Attachments.CashCollect:Clone()

        clone.Parent = HumanoidRootPart

        local v1 = SoundService:FindFirstChild("CashCollect", true)

        p1.Modules.Sound.Play({
            Name = "CashCollect",
            Parent = HumanoidRootPart,
            PlaybackSpeed = if not p3 or not v1 then nil else v1.PlaybackSpeed * p3
        })

        for _, child in ipairs(clone:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child:Emit((math.max(math.round((child:GetAttribute("EmitCount") or 25) * (p2 or 1)), 1)))
            end
        end

        Debris:AddItem(clone, 3)
    end,
    Tier = function(p4, p5) -- Tier | line: 52
        local Tiers = p4.Config.PolishConfig.PE04.Tiers

        for _, v4 in ipairs(Tiers) do
            if not v4.Upto or p5 < v4.Upto then
                return v4
            end
        end

        return Tiers[#Tiers]
    end,
    Payday = function(p6, p7) -- Payday | line: 64
        -- upvalues: Players (copy), Debris (copy), TweenService (copy)
        local PE04 = p6.Config.PolishConfig.PE04
        local Part = p6.Part

        if Part then
            local Attachment = Part:FindFirstChild("Attachment")
            local BillboardGui = Instance.new("BillboardGui")

            BillboardGui.Name = "PondPayday"
            BillboardGui.Adornee = Attachment or Part
            BillboardGui.Size = UDim2.fromScale(PE04.PopWidth, PE04.PopHeight)
            BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, PE04.PopAbove, 0)
            BillboardGui.LightInfluence = 0
            BillboardGui.Parent = Part

            local TextLabel = Instance.new("TextLabel")

            TextLabel.BackgroundTransparency = 1
            TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            TextLabel.Position = UDim2.fromScale(0.5, 0.5)
            TextLabel.Size = UDim2.fromScale(1, 1)
            TextLabel.Font = Enum.Font.FredokaOne
            TextLabel.TextScaled = true
            TextLabel.Text = string.format(PE04.PopFormat, p6.Modules.Pond.Sim.FormatMoney(p7))
            TextLabel.TextColor3 = PE04.PopColor
            TextLabel.Parent = BillboardGui

            local UIStroke = Instance.new("UIStroke")

            UIStroke.Color = PE04.StrokeColor
            UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
            UIStroke.Thickness = PE04.Stroke
            UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
            UIStroke.Parent = TextLabel

            local UIScale = Instance.new("UIScale")

            UIScale.Scale = PE04.PopFrom
            UIScale.Parent = TextLabel
            TweenService:Create(UIScale, TweenInfo.new(PE04.PopTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play()
            TweenService:Create(BillboardGui, TweenInfo.new(PE04.FloatTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                StudsOffsetWorldSpace = BillboardGui.StudsOffsetWorldSpace + Vector3.new(0, PE04.FloatRise, 0)
            }):Play()

            local v6 = TweenInfo.new(PE04.FloatTime / 2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, PE04.FloatTime / 2)

            TweenService:Create(TextLabel, v6, {
                TextTransparency = 1
            }):Play()
            TweenService:Create(UIStroke, v6, {
                Transparency = 1
            }):Play()
            Debris:AddItem(BillboardGui, PE04.FloatTime + 0.1)
        end

        p6:RollDown(p7)
        p6.Controllers.Pets:HopPond((tostring(Players.LocalPlayer.UserId)))
    end,
    RollDown = function(p8, p9) -- RollDown | line: 107
        local PE04 = p8.Config.PolishConfig.PE04
        local elapsed = os.clock()

        p8.RollUntil = elapsed + PE04.RollTime

        local t5 = {}

        p8.Roll = t5
        task.spawn(function() -- line: 114
            -- upvalues: p8 (copy), p9 (copy), PE04 (copy), elapsed (copy), t5 (copy)
            while p8.Roll == t5 and p8.Label and p8.Label.Parent and os.clock() < p8.RollUntil do
                local v7 = p9 * (1 - (os.clock() - elapsed) / PE04.RollTime) ^ 2

                p8.Label.Text = string.format("Collect: <font color=\"#00FF00\">%s$</font>", p8.Modules.Pond.Sim.FormatMoney(v7))
                task.wait()
            end
        end)
    end,
    Bind = function(p10) -- Bind | line: 123
        -- upvalues: Players (copy), t1 (copy)
        if p10.Bound then
            return
        end

        p10.Bound = true
        p10.Events.Client("Pond"):Connect(function(p11, p12) -- line: 128
            -- upvalues: p10 (copy), Players (copy), t1 (copy)
            if p11 ~= "Collected" or not p10.Active then
                return
            end

            if not p10.Config.PolishConfig.PE04.Enabled or type(p12) ~= "number" or not p10:AtHome() then
                p10:PlayEffect()

                return
            end

            local v8 = p10:Tier(p12)
            local v9 = t1[Players.LocalPlayer:GetAttribute("EventPerformanceTier")] or 1

            p10:PlayEffect(v8.Emit * v9, v8.Pitch)
            p10:Payday(p12)
        end)
    end
}

function t2.Update(p13) -- line: 143
    -- upvalues: Time (copy)
    if p13.Label and p13.Label.Parent then
        local v10 = p13:ViewedPond()

        if type(v10) == "table" then
            if not (os.clock() < p13.RollUntil) then
                local v11 = p13.Modules.Pond.Sim:Project(v10, Time.Now(true))

                p13.Label.Text = string.format("Collect: <font color=\"#00FF00\">%s$</font>", p13.Modules.Pond.Sim.FormatMoney(v11))
            end

            p13:UpdateOffline(v10)
        end
    end
end

function t2.UpdateOffline(p14, p15) -- line: 164
    if not (p14.OfflineFrame and p14.OfflineLabel) then
        return
    end

    local v12 = if p14:AtHome() then math.floor(p15.OfflineCash or 0) else 0

    p14.OfflineFrame.Visible = v12 >= 1

    if v12 >= 1 then
        p14.OfflineLabel.Text = string.format("Offline Cash: <font color=\"#00BFFF\">%s$</font>", p14.Modules.Pond.Sim.FormatMoney(v12))
    end
end

function t2.Start(p16, p17) -- line: 175
    -- upvalues: Players (copy)
    p16:Stop()
    p16:Bind()

    local Interactable = p17:FindFirstChild("Interactable")
    local Collect = Interactable and Interactable:FindFirstChild("Collect")

    if not (Collect and Collect:IsA("BasePart")) then
        return
    end

    p16.Active = true
    p16.Part = Collect
    p16.Connections = {}

    local Attachment = Collect:FindFirstChild("Attachment")
    local v14 = Attachment and Attachment:FindFirstChildOfClass("BillboardGui")
    local Cash = v14 and v14:FindFirstChild("Cash")
    local Offline = v14 and v14:FindFirstChild("Offline")

    p16.Label = Cash and Cash:FindFirstChild("TextLabel") or false
    p16.OfflineFrame = Offline or false
    p16.OfflineLabel = Offline and Offline:FindFirstChild("TextLabel") or false

    if p16.OfflineFrame then
        p16.OfflineFrame.Visible = false
    end

    table.insert(p16.Connections, Collect.Touched:Connect(function(p18) -- line: 196
        -- upvalues: p16 (copy), Players (copy)
        if Players:GetPlayerFromCharacter(p18.Parent) == Players.LocalPlayer and p16:AtHome() and not (os.clock() - p16.LastFire < 1) then
            p16.LastFire = os.clock()
            p16.Events.Client("Pond"):Fire(true, "Collect")
        end
    end))
    p16.Thread = task.spawn(function() -- line: 207
        -- upvalues: p16 (copy)
        while p16.Active do
            p16:Update()
            task.wait(0.2)
        end
    end)
end

function t2.Stop(p19) -- line: 215
    p19.Active = false

    for _, v17 in ipairs(p19.Connections or {}) do
        v17:Disconnect()
    end

    p19.Connections = {}

    if p19.Thread then
        local cancel = task.cancel
        local Thread = p19.Thread

        pcall(cancel, Thread)
        p19.Thread = false
    end

    p19.Part = false
    p19.Label = false
    p19.OfflineFrame = false
    p19.OfflineLabel = false
end

return t2
