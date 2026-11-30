-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("Debris")

local Players = game:GetService("Players")
local Sound = require(ReplicatedStorage.Shared.Modules.Sound)
local Confetti = require(ReplicatedStorage.Shared.Utils.Messaging.Confetti)
local MomentsConfig = require(ReplicatedStorage.Shared.Config.MomentsConfig)
local MomentsState = require(ReplicatedStorage.Shared.Modules.UI.MomentsState)
local NotificationConfig = require(ReplicatedStorage.Shared.Config.NotificationConfig)
local Style = require(script.Parent.Style)
local Announces = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Misc"):WaitForChild("Announces")
local Template = Announces:WaitForChild("Template")
local v1 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v2 = TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local v3 = TweenInfo.new(0.25, Enum.EasingStyle.Linear)
local v4 = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In)
local t1 = {}
local t2 = {}
local t3 = {}
local n1 = 0
local n2 = (-1e999)
local n3 = (-1e999)

local function getExistingFrame(p1) -- line: 56
    -- upvalues: Announces (copy)
    for _, child in ipairs(Announces:GetChildren()) do
        if child.Name == "Notification" and child:GetAttribute("Text") == p1 and not child:HasTag("Finished") and not child:GetAttribute("ForceClose") then
            return child
        end
    end

    return nil
end

local function fadeTo(p2, p3, p4) -- line: 65
    -- upvalues: TweenService (copy)
    local v5 = TweenInfo.new(p4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    TweenService:Create(p2, v5, {
        TextTransparency = p3
    }):Play()

    local UIStroke = p2:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        TweenService:Create(UIStroke, v5, {
            Transparency = p3
        }):Play()
    end
end

local function animateIn(p5, p6) -- line: 74
    -- upvalues: TweenService (copy), NotificationConfig (copy), Style (copy), v2 (copy), v3 (copy), fadeTo (copy)
    if not (p5 and p5.Parent) then
        return print("notification frame has no parent")
    end

    local TextLabel = p5:FindFirstChild("TextLabel")

    if not TextLabel then
        return
    end

    TextLabel.Position = UDim2.fromScale(0.5, 3)
    TextLabel.Rotation = 2
    TextLabel.TextTransparency = 1

    local UIStroke = TextLabel:FindFirstChildOfClass("UIStroke")

    if UIStroke then
        UIStroke.Transparency = 1
    end

    TweenService:Create(TextLabel, v2, {
        Position = UDim2.fromScale(0.5, 0.5)
    }):Play()
    TweenService:Create(TextLabel, v3, {
        Rotation = 2
    }):Play()
    fadeTo(TextLabel, 0, NotificationConfig.FADE_IN)
    task.delay(0.2, function() -- line: 92
        -- upvalues: p6 (copy), TextLabel (copy), TweenService (copy), Style (copy)
        if TextLabel and TextLabel.Parent then
            if Style.Preset(p6.Style).Shake then
                Style.Shake(TextLabel, p6)
            else
                TweenService:Create(TextLabel, TweenInfo.new(0.5), {
                    Rotation = 0
                }):Play()
            end
        end
    end)
end

local function animateOut(p7) -- line: 104
    -- upvalues: TweenService (copy), NotificationConfig (copy), v4 (copy), fadeTo (copy)
    if not (p7 and p7.Parent) then
        return print("notification frame has no parent")
    end

    local TextLabel = p7:FindFirstChild("TextLabel")

    if TextLabel then
        fadeTo(TextLabel, 1, NotificationConfig.FADE_OUT)
    end

    local tween = TweenService:Create(p7, v4, {
        Size = UDim2.fromScale(0, 0)
    })

    tween:Play()
    tween.Completed:Connect(function() -- line: 117
        -- upvalues: p7 (copy)
        p7:Destroy()
    end)
end

local t4 = {}

local function bounceAnimation(p8) -- line: 124
    -- upvalues: TweenService (copy), v1 (copy), t4 (copy)
    if not (p8 and p8.Parent) then
        return print("notification frame has no parent")
    end

    local TextLabel = p8:FindFirstChild("TextLabel")
    local UIScale = TextLabel and TextLabel:FindFirstChild("UIScale")

    if not UIScale then
        return
    end

    local UITextSizeConstraint = TextLabel:FindFirstChildOfClass("UITextSizeConstraint")
    local BaseMax, BaseMax2

    if UITextSizeConstraint then
        BaseMax2 = UITextSizeConstraint:GetAttribute("BaseMax")
        BaseMax = BaseMax2

        if BaseMax2 == nil then
            BaseMax2 = UITextSizeConstraint.MaxTextSize
            BaseMax = BaseMax2
            UITextSizeConstraint:SetAttribute("BaseMax", BaseMax2)
        end
    end

    if t4[TextLabel] then
        t4[TextLabel]:Cancel()
        t4[TextLabel] = nil
    end

    if UITextSizeConstraint and t4[UITextSizeConstraint] then
        t4[UITextSizeConstraint]:Cancel()
        t4[UITextSizeConstraint] = nil
    end

    UIScale.Scale = 1.35

    local tween = TweenService:Create(UIScale, v1, {
        Scale = 1
    })

    t4[TextLabel] = tween
    tween:Play()
    tween.Completed:Once(function() -- line: 156
        -- upvalues: TextLabel (copy), t4 (copy)
        t4[TextLabel] = nil
    end)

    if not UITextSizeConstraint then
        return
    end

    UITextSizeConstraint.MaxTextSize = math.floor(BaseMax2 * 1.35)

    local tween2 = TweenService:Create(UITextSizeConstraint, v1, {
        MaxTextSize = BaseMax2
    })

    t4[UITextSizeConstraint] = tween2
    tween2:Play()
    tween2.Completed:Once(function() -- line: 165
        -- upvalues: UITextSizeConstraint (copy), BaseMax (ref), t4 (copy)
        t4[UITextSizeConstraint] = nil
        UITextSizeConstraint.MaxTextSize = BaseMax
    end)
end

local function typewrite(p9, p10, p11, p12) -- line: 177
    -- upvalues: Style (copy)
    local TextLabel = p9:FindFirstChild("TextLabel")

    if not (TextLabel and p10.RichText) then
        return
    end

    p9:SetAttribute("Typing", true)

    for i = 1, p12 do
        if not p9.Parent or p9:GetAttribute("ForceClose") then
            break
        end

        Style.Paint(TextLabel, string.format(p10.RichText, Style.Reveal(p11, i, "|"), ""))
        task.wait(0.03)
    end

    p9:SetAttribute("Typing", false)
end

local function deploy(p13, p14) -- line: 193
    -- upvalues: Confetti (copy), MomentsConfig (copy), MomentsState (copy), Style (copy), t2 (copy), n3 (ref), animateIn (copy), animateOut (copy), bounceAnimation (copy), typewrite (copy)
    if not (p13 and p13.Parent) then
        return print("notification frame has no parent")
    end

    local function updateText() -- line: 196
        -- upvalues: p13 (copy), p14 (copy), Style (copy)
        if p13:GetAttribute("Typing") then
            return
        end

        local Duplicates = p13:GetAttribute("Duplicates")
        local v7 = Duplicates > 1 and (" (x%*)"):format(Duplicates) or ""
        local TextLabel = p13:FindFirstChild("TextLabel")

        if TextLabel and p14.RichText then
            Style.Paint(TextLabel, string.format(p14.RichText, p14.Display or p14.Text, v7))
        end
    end

    local v8 = Style.Tokenize(p14.Display or p14.Text)
    local v9 = Style.CountVisible(v8)
    local v10 = tick()
    local v11 = (p14.Duration or 3) + v9 * 0.03
    local connection = p13:GetAttributeChangedSignal("Duplicates"):Connect(function() -- line: 218
        -- upvalues: p13 (copy), updateText (copy), v10 (ref), bounceAnimation (copy)
        v10 = tick()
        updateText()
        bounceAnimation(p13)
    end)

    task.spawn(function() -- line: 224
        -- upvalues: p13 (copy), p14 (copy), updateText (copy), v8 (copy), v9 (copy), typewrite (copy)
        typewrite(p13, p14, v8, v9)
        updateText()
    end)
    animateIn(p13, p14)

    if p14.Confetti then
        local elapsed = os.clock()

        if not MomentsState.Calm or elapsed - n3 >= MomentsConfig.CONFETTI_GAP then
            n3 = elapsed
            task.spawn(Confetti)
        end
    end

    local v12 = MomentsConfig.LANE_BUSY_DURATION + v9 * 0.03

    while true and tick() - v10 < (if not (MomentsState.Calm and #t2 > 0) then v11 else math.min(v11, v12)) and p13.Parent do
        if p13:GetAttribute("ForceClose") then
            break
        end

        task.wait(0.1)
    end

    if connection then
        connection:Disconnect()
    end

    p13:AddTag("Finished")
    animateOut(p13)
end

local function retireOldest() -- line: 256
    -- upvalues: Announces (copy)
    local t5 = {}

    for _, child in ipairs(Announces:GetChildren()) do
        if child.Name == "Notification" and not child:HasTag("Finished") and not child:GetAttribute("ForceClose") then
            table.insert(t5, child)
        end
    end

    if #t5 < 4 then
        return
    end

    table.sort(t5, function(p15, p16) -- line: 266
        return p15.LayoutOrder < p16.LayoutOrder
    end)

    for i = 1, #t5 - 4 + 1 do
        t5[i]:SetAttribute("ForceClose", true)
    end
end

local function createFrame(p17) -- line: 274
    -- upvalues: MomentsState (copy), Style (copy), Announces (copy), Template (copy), retireOldest (copy)
    local clone = Template:Clone()

    clone.Name = "Notification"
    clone.Visible = true
    clone:SetAttribute("Text", p17.Text)
    clone:SetAttribute("Duplicates", 1)

    local TextLabel = clone:WaitForChild("TextLabel")

    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.Rotation = 0
    TextLabel.Text = ""

    if not TextLabel:FindFirstChildOfClass("UIScale") then
        Instance.new("UIScale").Parent = TextLabel
    end

    Style.Apply(TextLabel, p17)
    clone.LayoutOrder = Style.NextOrder()

    if not MomentsState.Calm then
        retireOldest()
    end

    clone.Parent = Announces

    return clone
end

local function playSound(p18) -- line: 299
    -- upvalues: Sound (copy), t1 (copy)
    if p18.DisableSound then
        return
    end

    local v13 = p18.Sound or "Notification"
    local elapsed = os.clock()

    if elapsed - (t1[v13] or (-1e999)) >= 0.5 then
        t1[v13] = elapsed
        Sound.Play(v13)
    end
end

local function laneQueued(p19) -- line: 332
    -- upvalues: t2 (copy)
    for _, v14 in ipairs(t2) do
        if v14.Text == p19 then
            return v14
        end
    end

    return nil
end

task.spawn(function() -- line: 341
    -- upvalues: Sound (copy), MomentsConfig (copy), MomentsState (copy), t1 (copy), t2 (copy), t3 (copy), n1 (ref), n2 (ref), deploy (copy), createFrame (copy)
    while true do
        task.wait(0.1)

        local elapsed = os.clock()
        local v15 = #t2 > 0

        v15 = v15 and n1 < MomentsConfig.LANE_MAX and elapsed - n2 >= MomentsConfig.LANE_GAP and MomentsState.LaneHoldUntil <= elapsed

        if v15 then
            local v17 = table.remove(t2, 1)

            n1 += 1
            n2 = os.clock()

            if not v17.DisableSound then
                local v18 = v17.Sound or "Notification"
                local elapsed = os.clock()

                if elapsed - (t1[v18] or (-1e999)) >= 0.5 then
                    t1[v18] = elapsed
                    Sound.Play(v18)
                end
            end

            local v19 = t3[v17]

            t3[v17] = nil
            task.spawn(function() -- line: 317
                -- upvalues: v17 (copy), v19 (copy), n1 (ref), deploy (copy), createFrame (copy)
                local function v20() -- line: 318
                    -- upvalues: v17 (copy), v19 (copy), deploy (copy), createFrame (copy)
                    local v21 = createFrame(v17)

                    if v19 then
                        v21:SetAttribute("Duplicates", v19)
                    end

                    deploy(v21, v17)
                end

                local ok, result = pcall(v20)

                n1 -= 1

                if not ok then
                    warn(string.format("notification_lane_failed: %s", (tostring(result))))
                end
            end)
        end
    end
end)

return function(p20) -- line: 351
    -- upvalues: Sound (copy), MomentsConfig (copy), MomentsState (copy), Style (copy), t1 (copy), t2 (copy), t3 (copy), getExistingFrame (copy), deploy (copy), createFrame (copy)
    p20.Text = p20.Text or ""
    p20.Delay = p20.Delay or 0
    p20.Duration = p20.Duration or 3
    p20.RichText = "%s%s"
    p20.Display = Style.Wrap(p20.Text, p20)

    if p20.Delay and p20.Delay > 0 then
        task.wait(p20.Delay)
    end

    local v22 = getExistingFrame(p20.Text)

    if not MomentsState.Calm or v22 then
        if not p20.DisableSound then
            local v23 = p20.Sound or "Notification"
            local elapsed = os.clock()

            if elapsed - (t1[v23] or (-1e999)) >= 0.5 then
                t1[v23] = elapsed
                Sound.Play(v23)
            end
        end

        if v22 then
            v22:SetAttribute("Duplicates", v22:GetAttribute("Duplicates") + 1)
        else
            task.spawn(function() -- line: 382
                -- upvalues: p20 (copy), deploy (copy), createFrame (copy)
                deploy(createFrame(p20), p20)
            end)
        end
    else
        local Text = p20.Text
        local v25 = false
        local v26

        for _, v27 in ipairs(t2) do
            if v27.Text == Text then
                v26 = v27
                v25 = true
                break
            end
        end

        if not v25 then
            v26 = nil
        end

        if v26 then
            t3[v26] = (t3[v26] or 1) + 1
        else
            table.insert(t2, p20)

            if #t2 > MomentsConfig.LANE_QUEUE_CAP then
                t3[table.remove(t2, 1)] = nil
            end
        end
    end
end
