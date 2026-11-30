-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local StrokeSize = require(game.ReplicatedStorage.Shared.Utils.Text.StrokeSize)
local v1 = Font.new("rbxasset://fonts/families/Nunito.json", Enum.FontWeight.Bold)
local v2 = Color3.fromRGB(255, 255, 255)
local v3 = Color3.fromRGB(255, 200, 0)
local v4 = Color3.fromRGB(26, 150, 196)
local v5 = Color3.fromRGB(200, 246, 255)
local v6 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v7 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local v8 = TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
local v9 = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUD"):FindFirstChild("UpdateTimer", true)
local UIStroke = v9 and v9:FindFirstChildOfClass("UIStroke")
local v10 = if UIStroke then UIStroke.Transparency else 0.5
local t1 = {}

local function tween(p1, p2, p3) -- line: 29
    -- upvalues: TweenService (copy)
    local tween = TweenService:Create(p1, p2, p3)

    tween:Play()

    return tween
end

local function quick(p4, p5, p6) -- line: 35
    return TweenInfo.new(p4, p5 or Enum.EasingStyle.Quad, p6 or Enum.EasingDirection.Out)
end

local function bigLabel(p7, p8) -- line: 39
    -- upvalues: v1 (copy), v2 (copy)
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = p7
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Position = UDim2.fromScale(0.5, 0.42)
    TextLabel.Size = p8
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextScaled = true
    TextLabel.FontFace = v1
    TextLabel.TextColor3 = v2
    TextLabel.Text = ""
    TextLabel.TextTransparency = 1
    TextLabel.ZIndex = 5

    local UIStroke = Instance.new("UIStroke")

    UIStroke.Color = Color3.new(0, 0, 0)
    UIStroke.Transparency = 1
    UIStroke.Parent = TextLabel

    return TextLabel, UIStroke
end

function t1.Sound(p9, p10) -- line: 59
    local v11 = p9.Settings.Sounds[p10]

    if v11 then
        p9.Controllers.Sound:Play(v11)
    end
end

function t1.Build(p11) -- line: 66
    -- upvalues: Players (copy), StrokeSize (copy), v2 (copy), v4 (copy), v5 (copy), bigLabel (copy), v10 (copy)
    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "RestartNotice"
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 20
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Enabled = false

    local Number, Number2 = bigLabel("Number", UDim2.fromOffset(160, 120))

    Number.TextScaled = false
    Number.TextSize = 100
    Number2.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    Number2.Thickness = 0.05

    local UIScale = Instance.new("UIScale")

    UIScale.Parent = Number
    Number.Parent = ScreenGui

    local Outro, Outro2 = bigLabel("Outro", UDim2.fromScale(0.7, 0.08))

    Outro.Parent = ScreenGui

    local Frame = Instance.new("Frame")

    Frame.Name = "Water"
    Frame.AnchorPoint = Vector2.new(0.5, 1)
    Frame.Position = UDim2.fromScale(0.5, 1)
    Frame.Size = UDim2.fromScale(1, 0)
    Frame.BackgroundColor3 = v4
    Frame.BorderSizePixel = 0
    Frame.ZIndex = 4

    local UIGradient = Instance.new("UIGradient")

    UIGradient.Rotation = 90
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.6),
        NumberSequenceKeypoint.new(1, 0.2)
    })
    UIGradient.Parent = Frame

    local Frame2 = Instance.new("Frame")

    Frame2.Name = "Crest"
    Frame2.Size = UDim2.new(1, 0, 0, 3)
    Frame2.BackgroundColor3 = v5
    Frame2.BackgroundTransparency = 0.35
    Frame2.BorderSizePixel = 0
    Frame2.ZIndex = 4
    Frame2.Parent = Frame
    Frame.Parent = ScreenGui
    ScreenGui.Parent = PlayerGui
    StrokeSize.Apply(Outro2, 3.5)

    local v12 = p11.Utils.Common.WaitFor.Path(PlayerGui, { "HUD", "Header", "Container", "Infos", "UpdateTimer" })
    local clone

    if v12 then
        clone = v12:Clone()
        clone.Name = "RestartTimer"
        clone.LayoutOrder = p11.Settings.LineLayoutOrder
        clone.Visible = false
        clone.TextColor3 = v2
        clone.Parent = v12.Parent
    end

    p11.Gui = {
        Root = ScreenGui,
        Number = Number,
        NumberScale = UIScale,
        NumberStroke = Number2,
        Outro = Outro,
        OutroStroke = Outro2,
        Water = Frame,
        Line = clone,
        LineStroke = clone and clone:FindFirstChildOfClass("UIStroke"),
        LineStrokeRest = v10
    }
end

function t1.Read(p12) -- line: 142
    -- upvalues: HttpService (copy)
    local Attribute = workspace:GetAttribute(p12.Settings.Attribute)

    if type(Attribute) == "string" then
        local function v13() -- line: 147
            -- upvalues: Attribute (copy), HttpService (copy)
            return HttpService:JSONDecode(Attribute)
        end

        local ok, result = pcall(v13)

        if ok and type(result) == "table" and type(result.At) == "number" then
            return result
        end

        warn(string.format("[RestartNotice] unreadable restart attribute: %s", (tostring(Attribute))))
    end

    return nil
end

function t1.FadeLine(p13, p14) -- line: 157
    -- upvalues: TweenService (copy), v6 (copy), v7 (copy)
    local Gui = p13.Gui
    local Line = Gui.Line

    if not Line then
        return
    end

    if not (p14 or Line.Visible) then
        Line.TextTransparency = 1

        if Gui.LineStroke then
            Gui.LineStroke.Transparency = 1
        end

        Line.Visible = true
    end

    local v14 = if p14 then v7 else v6

    TweenService:Create(Line, v14, {
        TextTransparency = p14 and 1 or 0
    }):Play()

    if Gui.LineStroke then
        TweenService:Create(Gui.LineStroke, v14, {
            Transparency = if p14 then 1 else Gui.LineStrokeRest
        }):Play()
    end

    if p14 then
        local Token = p13.Token

        task.delay(v14.Time, function() -- line: 177
            -- upvalues: p13 (copy), Line (copy), Token (copy)
            if Token == p13.Token then
                Line.Visible = false
            end
        end)
    end
end

function t1.SetBreathe(p15, p16) -- line: 185
    -- upvalues: TweenService (copy), v2 (copy), v3 (copy), v8 (copy)
    if p16 == (p15.Breathe ~= nil) then
        return
    end

    if p15.Breathe then
        p15.Breathe:Cancel()
        p15.Breathe = nil
    end

    local Line = p15.Gui.Line

    if Line then
        Line.TextColor3 = v2

        if p16 then
            local tween = TweenService:Create(Line, v8, {
                TextColor3 = v3
            })

            tween:Play()
            p15.Breathe = tween
        end
    end
end

function t1.Reset(p17) -- line: 203
    local Gui = p17.Gui

    p17:SetBreathe(false)
    Gui.Number.Text = ""
    Gui.Number.TextTransparency = 1
    Gui.NumberStroke.Transparency = 1
    Gui.Outro.TextTransparency = 1
    Gui.OutroStroke.Transparency = 1
    Gui.Water.Size = UDim2.fromScale(1, 0)
    Gui.Root.Enabled = false

    if Gui.Line then
        Gui.Line.Visible = false
    end
end

function t1.Stop(p18) -- line: 218
    p18.Token += 1

    if p18.Connection then
        p18.Connection:Disconnect()
        p18.Connection = nil
    end

    p18.Phase = nil
    p18:Reset()
end

function t1.Announce(p19, p20) -- line: 228
    local Token = p19.Token

    task.spawn(function() -- line: 230
        -- upvalues: p19 (copy), p20 (copy), Token (copy)
        local MapNotifications = p19.Controllers.Hud.MapNotifications
        local v15 = os.clock() + 10

        while not (MapNotifications.Banners and MapNotifications.Banners.Event) and os.clock() < v15 do
            task.wait(0.25)
        end

        if Token == p19.Token then
            local v16 = MapNotifications.Banners and MapNotifications.Banners.Event

            if v16 then
                local Settings = p19.Settings
                local Message = p20.Message

                if not Message then
                    Message = if p20.Reason == "Maintenance" then Settings.MaintenanceBanner else Settings.UpdateBanner
                end

                MapNotifications:Push(v16, Message)
                p19:Sound("Banner")
            else
                warn("[RestartNotice] MapNotifications event banner not bound; restart banner skipped")
            end
        end
    end)
end

function t1.EnterFinal(p21) -- line: 251
    p21.Phase = "Final"
    p21.LastNumber = nil
    p21:SetBreathe(false)
    p21:FadeLine(true)
end

function t1.PopNumber(p22, p23) -- line: 258
    -- upvalues: TweenService (copy)
    local Settings, Gui = p22.Settings, p22.Gui

    Gui.Number.Text = tostring(p23)
    Gui.Number.TextTransparency = 0
    Gui.NumberStroke.Transparency = 0

    local CurrentCamera = workspace.CurrentCamera
    local v18 = math.max((CurrentCamera and CurrentCamera.ViewportSize.Y or 1080) * Settings.NumberHeight / 100, 1)

    Gui.NumberScale.Scale = v18 * Settings.NumberPopScale

    local NumberScale = Gui.NumberScale
    local NumberPopSeconds = Settings.NumberPopSeconds
    local Back = Enum.EasingStyle.Back

    TweenService:Create(NumberScale, TweenInfo.new(NumberPopSeconds, Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = v18
    }):Play()
    p22:Sound("Number")
end

function t1.EnterOutro(p24) -- line: 271
    -- upvalues: TweenService (copy)
    p24.Phase = "Outro"

    local Settings, Gui = p24.Settings, p24.Gui

    Gui.Outro.Text = Settings.OutroText
    TweenService:Create(Gui.Number, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 1
    }):Play()
    TweenService:Create(Gui.NumberStroke, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1
    }):Play()
    TweenService:Create(Gui.Outro, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 0
    }):Play()
    TweenService:Create(Gui.OutroStroke, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 0
    }):Play()

    local Water = Gui.Water
    local Sine = Enum.EasingStyle.Sine

    TweenService:Create(Water, TweenInfo.new(0.8, Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1, Settings.WaterOutroHeight)
    }):Play()
    p24:Sound("Outro")
end

function t1.Step(p25) -- line: 284
    -- upvalues: Exact (copy), TweenService (copy)
    local Settings, Gui, Data = p25.Settings, p25.Gui, p25.Data
    local v25 = Data.At - Exact()

    if p25.Phase == "Line" then
        local v27 = math.max(math.ceil(v25), 0)

        if v27 ~= p25.LastSecond and Gui.Line then
            p25.LastSecond = v27

            local v28 = if Data.Reason == "Maintenance" then Settings.MaintenanceLine else Settings.UpdateLine

            Gui.Line.Text = string.format(v28, string.format("<font color=\"%s\">%s</font>", "#FFC800", p25.Utils.Common.Elapsed(v27, "Full")))
        end

        p25:SetBreathe(v25 <= Settings.BreatheBelow)

        if v25 <= Settings.FinalCountdown then
            p25:EnterFinal()
        end
    end

    if p25.Phase == "Final" then
        local v29 = math.ceil(v25)

        if v29 >= 1 and v29 ~= p25.LastNumber then
            p25.LastNumber = v29
            p25:PopNumber(v29)
        end

        local v31 = 1 - math.clamp(v25 / Settings.FinalCountdown, 0, 1)

        Gui.Water.Size = UDim2.fromScale(1, v31 * Settings.WaterRiseHeight)

        if v25 <= 0 then
            p25:EnterOutro()
        end
    end

    if p25.Phase ~= "Outro" or not Data.Preview or not (v25 <= -Settings.PreviewOutroHold) then
        return
    end

    p25.Phase = "Done"

    local Token = p25.Token

    TweenService:Create(Gui.Outro, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 1
    }):Play()
    TweenService:Create(Gui.OutroStroke, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1
    }):Play()

    local Water = Gui.Water
    local Sine = Enum.EasingStyle.Sine
    local In = Enum.EasingDirection.In
    local tween = TweenService:Create(Water, TweenInfo.new(0.6, Sine or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1, 0)
    })

    tween:Play()
    tween.Completed:Once(function() -- line: 321
        -- upvalues: p25 (copy), Token (copy)
        if Token == p25.Token then
            p25:Stop()
        end
    end)
end

function t1.Refresh(p26) -- line: 329
    -- upvalues: Exact (copy), RunService (copy)
    local v35 = p26:Read()

    p26:Stop()

    if not v35 then
        return
    end

    local Settings = p26.Settings
    local v36 = v35.At - Exact()

    if v35.Preview and v36 <= -Settings.PreviewOutroHold then
        return
    end

    p26.Data = v35
    p26.LastSecond = nil
    p26.LastNumber = nil
    p26.Gui.Root.Enabled = true

    if Settings.FinalCountdown < v36 then
        p26.Phase = "Line"
        p26:FadeLine(false)

        if Settings.BannerMinSeconds < v36 then
            p26:Announce(v35)
        end
    elseif v36 > 0 then
        p26.Phase = "Final"
    else
        p26:EnterOutro()
    end

    p26.Connection = RunService.Heartbeat:Connect(function() -- line: 359
        -- upvalues: p26 (copy)
        p26:Step()
    end)
end

function t1.Init(p27) -- line: 364
    p27.Settings = p27.Config.RestartNoticeConfig

    if p27.Settings.Enabled then
        p27.Token = 0
        p27:Build()
        p27:Reset()
        workspace:GetAttributeChangedSignal(p27.Settings.Attribute):Connect(function() -- line: 374
            -- upvalues: p27 (copy)
            p27:Refresh()
        end)
        p27:Refresh()
    end
end

return t1
