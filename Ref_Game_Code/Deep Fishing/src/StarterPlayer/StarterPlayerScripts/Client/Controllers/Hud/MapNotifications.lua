-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local v1 = UDim2.fromScale(-0.12, 0.5)
local v2 = UDim2.fromScale(1.12, 0.5)
local v3 = TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local v4 = TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v5 = TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v6 = TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local v7 = TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v8 = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local v9 = TweenInfo.new(0.34, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
local t2 = {
    Location = {
        Frame = "NewLocation",
        Line = "YellowLine",
        Label = "LocationName",
        Mode = "Replace"
    },
    Event = {
        Frame = "NewMapEvent",
        Line = "BlueLine",
        Label = "EventName",
        Mode = "Queue"
    }
}

return {
    BuildSheen = function(_, p2) -- BuildSheen | line: 102
        -- upvalues: v1 (copy)
        local Sheen = p2:FindFirstChild("Sheen")

        if Sheen and Sheen:IsA("Frame") then
            Sheen.Size = UDim2.fromScale(0.16, 1)
            Sheen.Rotation = 0

            local UIGradient = Sheen:FindFirstChildOfClass("UIGradient")

            if UIGradient then
                UIGradient.Rotation = 12
            end

            p2.ClipsDescendants = true

            return Sheen
        end

        p2.ClipsDescendants = true

        local Frame = Instance.new("Frame")

        Frame.Name = "Sheen"
        Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame.Position = v1
        Frame.Size = UDim2.fromScale(0.16, 1)
        Frame.BackgroundColor3 = Color3.new(1, 1, 1)
        Frame.BorderSizePixel = 0
        Frame.Visible = false

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Rotation = 12
        UIGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.5, 0.45),
            NumberSequenceKeypoint.new(1, 1)
        })
        UIGradient.Parent = Frame
        Frame.Parent = p2

        return Frame
    end,
    Bind = function(p3, p4, p5) -- Bind | line: 141
        local v10 = p4:FindFirstChild(p5.Frame)
        local v11, v12, v13, v14

        if v10 then
            v12 = v10:FindFirstChild("BlackBG")
            v13 = v10:FindFirstChild(p5.Line)
            v14 = v10:FindFirstChild(p5.Label)

            if v12 and v13 and v14 then
                v11 = v14:FindFirstChildOfClass("UIScale") or Instance.new("UIScale")
                v11.Parent = v14

                local t3 = {
                    Mode = p5.Mode,
                    Frame = v10,
                    Bar = v12,
                    BarGradient = v12:FindFirstChildOfClass("UIGradient"),
                    Line = v13,
                    LineGradient = v13:FindFirstChildOfClass("UIGradient"),
                    Label = v14,
                    Stroke = v14:FindFirstChildOfClass("UIStroke"),
                    LabelGradient = v14:FindFirstChildOfClass("UIGradient"),
                    Scale = v11,
                    Tweens = {},
                    Queue = {},
                    BarSize = v12.Size,
                    LineSize = v13.Size
                }

                t3.BarOffset = if t3.BarGradient then t3.BarGradient.Offset else Vector2.zero
                t3.LineOffset = if t3.LineGradient then t3.LineGradient.Offset else Vector2.zero
                t3.TextTransparency = v14.TextTransparency
                t3.StrokeTransparency = if t3.Stroke then t3.Stroke.Transparency else 0
                t3.LineColor = v13.BackgroundColor3
                t3.LabelColor = if t3.LabelGradient then t3.LabelGradient.Color else nil
                t3.LabelPosition = v14.Position
                t3.LabelSize = v14.Size
                t3.Sheen = p3:BuildSheen(v12)
                p3:Rest(t3)

                return t3
            end
        else
            v14 = v10
            v12 = v10
            v13 = v10
        end

        warn(string.format("[MapNotifications] %s is missing BlackBG / %s / %s", p5.Frame, p5.Line, p5.Label))

        return nil
    end,
    Init = function(p6) -- Init | line: 189
        -- upvalues: Players (copy), t2 (copy)
        local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
        local v15 = p6.Utils.Common.WaitFor.Path(PlayerGui, { "HUD", "Header", "MapNotifications" }, 20)

        if not v15 then
            return
        end

        local t4 = {}

        for v16, v17 in pairs(t2) do
            t4[v16] = p6:Bind(v15, v17)
        end

        p6.Banners = t4
    end,
    Tween = function(_, p8, p9, p10, p11) -- Tween | line: 207
        -- upvalues: TweenService (copy)
        if not p9 then
            return
        end

        local tween = TweenService:Create(p9, p10, p11)

        table.insert(p8.Tweens, tween)
        tween:Play()
    end,
    CancelTweens = function(_, p13) -- CancelTweens | line: 216
        for _, v18 in ipairs(p13.Tweens) do
            v18:Cancel()
        end

        table.clear(p13.Tweens)
    end,
    Rest = function(p14, p15) -- Rest | line: 226
        -- upvalues: v1 (copy)
        p15.Frame.Visible = false
        p15.Bar.Size = p15.BarSize
        p15.Line.Size = p15.LineSize
        p15.Line.BackgroundColor3 = p15.LineColor
        p15.Label.TextTransparency = p15.TextTransparency
        p15.Scale.Scale = 1

        if p15.BarGradient then
            p15.BarGradient.Offset = p15.BarOffset
        end

        if p15.LineGradient then
            p15.LineGradient.Offset = p15.LineOffset
        end

        if p15.Stroke then
            p15.Stroke.Transparency = p15.StrokeTransparency
        end

        if p15.LabelGradient and p15.LabelColor then
            p15.LabelGradient.Color = p15.LabelColor
        end

        p15.Sheen.Visible = false
        p15.Sheen.Position = v1
        p14:HideArrival(p15)
    end,
    Stop = function(p16, p17) -- Stop | line: 250
        p17.Token = nil
        p16:CancelTweens(p17)
    end,
    Tint = function(_, p19, p20) -- Tint | line: 258
        if p20 then
            p19.Line.BackgroundColor3 = p20

            if p19.LabelGradient then
                p19.LabelGradient.Color = ColorSequence.new(p20, p20:Lerp(Color3.new(0, 0, 0), 0.2))
            end
        else
            p19.Line.BackgroundColor3 = p19.LineColor

            if p19.LabelGradient and p19.LabelColor then
                p19.LabelGradient.Color = p19.LabelColor
            end
        end
    end,
    Dismiss = function(p21, p22, p23) -- Dismiss | line: 282
        -- upvalues: v8 (copy), v9 (copy)
        p21:Tween(p22, p22.Label, v8, {
            TextTransparency = 1
        })
        p21:Tween(p22, p22.Stroke, v8, {
            Transparency = 1
        })
        p21:Tween(p22, p22.Scale, v8, {
            Scale = 0.9
        })

        if p22.Arrival then
            for _, v19 in ipairs(p22.Arrival.Labels) do
                p21:Tween(p22, v19, v8, {
                    TextTransparency = 1
                })
                p21:Tween(p22, v19:FindFirstChildOfClass("UIStroke"), v8, {
                    Transparency = 1
                })
            end
        end

        task.delay(0.12, function() -- line: 293
            -- upvalues: p21 (copy), p22 (copy), p23 (copy), v9 (copy)
            if p22.Token ~= p23 then
                return
            end

            p21:Tween(p22, p22.Bar, v9, {
                Size = p21:Squeezed(p22.BarSize)
            })
            p21:Tween(p22, p22.Line, v9, {
                Size = p21:Squeezed(p22.LineSize)
            })
            p21:Tween(p22, p22.BarGradient, v9, {
                Offset = Vector2.new(1.15, p22.BarOffset.Y)
            })
            p21:Tween(p22, p22.LineGradient, v9, {
                Offset = Vector2.new(1.15, p22.LineOffset.Y)
            })
        end)
        task.delay(0.5, function() -- line: 303
            -- upvalues: p21 (copy), p22 (copy), p23 (copy)
            if p22.Token ~= p23 then
                return
            end

            p22.Token = nil
            p21:CancelTweens(p22)
            p21:Rest(p22)
            p21:Advance(p22)
        end)
    end,
    Squeezed = function(_, p25) -- Squeezed | line: 315
        return UDim2.new(p25.X.Scale * 0.9, p25.X.Offset * 0.9, p25.Y.Scale, p25.Y.Offset)
    end,
    Flat = function(_, p27) -- Flat | line: 319
        return UDim2.new(0, 0, p27.Y.Scale, p27.Y.Offset)
    end,
    ArrivalLabels = function(p28, p29) -- ArrivalLabels | line: 326
        if p29.Arrival then
            return p29.Arrival
        end

        local P06 = p28.Config.PolishConfig.P06

        local function clone(p30, p31, p32, p33) -- line: 331
            -- upvalues: p29 (copy)
            local clone = p29.Label:Clone()

            clone.Name = p30
            clone.Position = UDim2.fromScale(0.5, p31)
            clone.Size = UDim2.fromScale(p32, p33)
            clone.Visible = false
            clone.Parent = p29.Frame

            return clone
        end

        local EyebrowY, EyebrowWidth, EyebrowHeight = P06.EyebrowY, P06.EyebrowWidth, P06.EyebrowHeight
        local clone2 = p29.Label:Clone()

        clone2.Name = "ArrivalEyebrow"
        clone2.Position = UDim2.fromScale(0.5, EyebrowY)
        clone2.Size = UDim2.fromScale(EyebrowWidth, EyebrowHeight)
        clone2.Visible = false
        clone2.Parent = p29.Frame

        local UIGradient = clone2:FindFirstChildOfClass("UIGradient")

        if UIGradient then
            UIGradient.Color = ColorSequence.new(P06.EyebrowColor, P06.EyebrowColor:Lerp(Color3.new(0, 0, 0), 0.2))
        end

        local SpeciesY, SpeciesWidth, SpeciesHeight = P06.SpeciesY, P06.SpeciesWidth, P06.SpeciesHeight
        local clone3 = p29.Label:Clone()

        clone3.Name = "ArrivalSpecies"
        clone3.Position = UDim2.fromScale(0.5, SpeciesY)
        clone3.Size = UDim2.fromScale(SpeciesWidth, SpeciesHeight)
        clone3.Visible = false
        clone3.Parent = p29.Frame
        p29.Arrival = {
            Eyebrow = clone2,
            Species = clone3,
            Labels = { clone2, clone3 }
        }

        return p29.Arrival
    end,
    HideArrival = function(_, p35) -- HideArrival | line: 350
        p35.Label.Position = p35.LabelPosition
        p35.Label.Size = p35.LabelSize

        if p35.Arrival then
            for _, v20 in ipairs(p35.Arrival.Labels) do
                v20.Visible = false
            end
        end
    end,
    ShowArrival = function(p36, p37, p38, p39) -- ShowArrival | line: 360
        -- upvalues: v5 (copy)
        local P06 = p36.Config.PolishConfig.P06
        local v21 = p36:ArrivalLabels(p37)

        p37.Label.Position = UDim2.new(p37.LabelPosition.X, UDim.new(P06.NameY, 0))
        p37.Label.Size = UDim2.new(p37.LabelSize.X, UDim.new(P06.NameHeight, 0))
        v21.Eyebrow.Text = P06.Eyebrow
        v21.Species.Text = string.format(P06.SpeciesFormat, p38.Found, p38.Total)

        local v22 = TweenInfo.new(P06.PopTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

        for v23, v24 in ipairs(v21.Labels) do
            local UIStroke = v24:FindFirstChildOfClass("UIStroke")
            local UIScale = v24:FindFirstChildOfClass("UIScale")

            v24.TextTransparency = 1

            if UIStroke then
                UIStroke.Transparency = 1
            end

            if UIScale then
                UIScale.Scale = P06.PopScale
            end

            if v24 == v21.Eyebrow then
                v24.Visible = true
            else
                v24.Visible = P06.ShowSpecies and p38.Total > 0
            end

            task.delay(0.22 + P06.PopDelay + (v23 - 1) * P06.SpeciesDelay, function() -- line: 379
                -- upvalues: p36 (copy), p37 (copy), p39 (copy), v22 (copy), v24 (copy), UIStroke (copy), UIScale (copy), v5 (copy)
                if p37.Token ~= p39 then
                    return
                end

                p36:Tween(p37, v24, v5, {
                    TextTransparency = p37.TextTransparency
                })
                p36:Tween(p37, UIStroke, v5, {
                    Transparency = p37.StrokeTransparency
                })
                p36:Tween(p37, UIScale, v22, {
                    Scale = 1
                })
            end)
        end
    end,
    Show = function(p40, p41, p42, p43, p44) -- Show | line: 390
        -- upvalues: v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy)
        p40:Stop(p41)

        local t5 = {}

        p41.Token = t5
        p40:HideArrival(p41)
        p41.Label.Text = p42
        p41.Label.TextTransparency = 1
        p41.Scale.Scale = 1.16
        p41.Bar.Size = p40:Flat(p41.BarSize)
        p41.Line.Size = p40:Flat(p41.LineSize)

        if p41.Stroke then
            p41.Stroke.Transparency = 1
        end

        if p41.BarGradient then
            p41.BarGradient.Offset = Vector2.new(-1, p41.BarOffset.Y)
        end

        if p41.LineGradient then
            p41.LineGradient.Offset = Vector2.new(-1, p41.LineOffset.Y)
        end

        p40:Tint(p41, p43)

        if p44 then
            p40:ShowArrival(p41, p44, t5)
        end

        p41.Sheen.Visible = false
        p41.Sheen.Position = v1
        p41.Frame.Visible = true
        p40:Tween(p41, p41.Bar, v3, {
            Size = p41.BarSize
        })
        p40:Tween(p41, p41.BarGradient, v3, {
            Offset = p41.BarOffset
        })
        task.delay(0.14, function() -- line: 424
            -- upvalues: p40 (copy), p41 (copy), t5 (copy), v4 (copy)
            if p41.Token ~= t5 then
                return
            end

            p40:Tween(p41, p41.Line, v4, {
                Size = p41.LineSize
            })
            p40:Tween(p41, p41.LineGradient, v4, {
                Offset = p41.LineOffset
            })
        end)
        task.delay(0.22, function() -- line: 435
            -- upvalues: p40 (copy), p41 (copy), t5 (copy), v5 (copy), v6 (copy)
            if p41.Token ~= t5 then
                return
            end

            p40:Tween(p41, p41.Label, v5, {
                TextTransparency = p41.TextTransparency
            })
            p40:Tween(p41, p41.Stroke, v5, {
                Transparency = p41.StrokeTransparency
            })
            p40:Tween(p41, p41.Scale, v6, {
                Scale = 1
            })
        end)
        task.delay(0.3, function() -- line: 444
            -- upvalues: p40 (copy), p41 (copy), t5 (copy), v1 (copy), v2 (copy), v7 (copy)
            if p41.Token ~= t5 then
                return
            end

            p41.Sheen.Position = v1
            p41.Sheen.Visible = true
            p40:Tween(p41, p41.Sheen, v7, {
                Position = v2
            })
            task.delay(0.55, function() -- line: 453
                -- upvalues: p41 (copy), t5 (copy)
                if p41.Token == t5 then
                    p41.Sheen.Visible = false
                end
            end)
        end)

        local v25 = 2.6 + (if p44 then p40.Config.PolishConfig.P06.HoldBonus else 0)

        task.delay(0.45 + v25, function() -- line: 461
            -- upvalues: p40 (copy), p41 (copy), t5 (copy)
            if p41.Token == t5 then
                p40:Dismiss(p41, t5)
            end
        end)
    end,
    Advance = function(p45, p46) -- Advance | line: 471
        local v26 = table.remove(p46.Queue, 1)

        if v26 then
            p45:Show(p46, v26.Text, v26.Tint)
        end
    end,
    Push = function(p47, p48, p49, p50, p51) -- Push | line: 486
        if p48.Mode ~= "Queue" or not p48.Token then
            table.clear(p48.Queue)
            p47:Show(p48, p49, p50, p51)
        else
            table.insert(p48.Queue, {
                Text = p49,
                Tint = p50
            })
        end
    end,
    Location = function(p52, p53, p54) -- Location | line: 498
        local v27 = p52.Banners and p52.Banners.Location

        if v27 then
            local v28 = p52.Config.WorldsConfig.DisplayNameOf(p53)

            if v28 then
                p52:Push(v27, v28, nil, if p54 then p52:Species(p53) else nil)
            else
                warn(string.format("[MapNotifications] unknown world [%s]", (tostring(p53))))
            end
        else
            warn(string.format("[MapNotifications] no Location banner bound; dropped [%s]", (tostring(p53))))
        end
    end,
    Species = function(p55, p56) -- Species | line: 520
        local v29 = p56 and p55.Config.WorldsConfig.KeyFromUIName(p56)
        local v30 = v29 and p55.Config.WorldsConfig.Get(v29)
        local v31 = v30 and v30.WorldNumber
        local v32 = p55.PlayerData:Get()
        local v33, v34

        if v32 and v32.Index then
            local Fish = v32.Index.Fish

            if Fish then
                v33 = Fish
                v34 = true
            else
                v34 = false
            end
        else
            v34 = false
        end

        if not v34 then
            v33 = {}
        end

        local n1 = 0
        local n2 = 0

        for v35, v36 in pairs(p55.Content.Item.Fish.Items) do
            if (v36.World or 1) == v31 then
                n2 += 1

                if type(v33[v35]) == "table" then
                    n1 += 1
                end
            end
        end

        return {
            Found = n1,
            Total = n2
        }
    end,
    Event = function(p57, p58, p59) -- Event | line: 541
        local v38 = p57.Banners and p57.Banners.Event

        if v38 then
            local v39 = p57.PlayerData:Get()

            if not (v39 and (v39.Tutorial or 0) < 100) then
                p57:Push(v38, p57.Config.BossEventConfig.BannerOf(p58) or string.format("%s Started", p58), p59)
            end
        else
            warn(string.format("[MapNotifications] no Event banner bound; dropped [%s]", (tostring(p58))))
        end
    end,
    Line = function(p60, p61, p62) -- Line | line: 559
        local v40 = p60.Banners and p60.Banners.Event

        if v40 then
            local v41 = p60.PlayerData:Get()

            if not (v41 and (v41.Tutorial or 0) < 100) then
                p60:Push(v40, p61, p62)
            end
        end
    end
}
