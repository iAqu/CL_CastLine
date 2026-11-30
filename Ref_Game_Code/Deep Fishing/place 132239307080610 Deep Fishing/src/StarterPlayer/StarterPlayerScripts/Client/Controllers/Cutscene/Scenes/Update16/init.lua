-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local UserInputService = game:GetService("UserInputService")
local Kit = require(script.Kit)
local Fx = require(script.Fx)
local Poses = require(script.Poses)
local Actors = require(script.Actors)
local Prepare = require(script.Prepare)
local t1 = {
    { "CrewUp", 11.6 },
    { "Cook", 8.4 },
    { "Feast", 24.4 },
    { "Also", 17 },
    { "Night", 12 }
}
local t2 = {}
local n1 = 0

for _, v1 in ipairs(t1) do
    if script:FindFirstChild(v1[1]) then
        t2[v1[1]] = n1
        n1 += v1[2]
    end
end

t2.End = n1

local v2 = CFrame.new(0, 2.5, 7)
local t3 = {
    U16VoCaptain01 = {
        Start = 0.14,
        End = 1.4
    },
    U16VoMitex01 = {
        Start = 0.14,
        End = 0.95
    },
    U16VoCaptain02 = {
        Start = 0.24,
        End = 1.58
    },
    U16VoChef01 = {
        Start = 0.24,
        End = 1.98
    },
    U16VoKatie01 = {
        Start = 0.16,
        End = 1.72
    },
    U16VoJojo01 = {
        Start = 0.14,
        End = 0.8
    },
    U16VoCaptain03 = {
        Start = 0.82,
        End = 3
    },
    U16VoChef02 = {
        Start = 0.1,
        End = 1.64
    },
    U16VoCaptain04 = {
        Start = 0.18,
        End = 0.8
    }
}
local t4 = {
    JoJo = {
        Name = "JoJo",
        Color = Color3.fromRGB(70, 228, 255)
    },
    kkahtie = {
        Name = "Katie",
        Color = Color3.fromRGB(255, 120, 200)
    },
    mitex = {
        Name = "Mitex",
        Color = Color3.fromRGB(110, 238, 120)
    },
    Captain = {
        Name = "Captain Fathom",
        Color = Color3.fromRGB(255, 196, 80)
    },
    Chef = {
        Name = "Harvest Chef",
        Color = Color3.fromRGB(255, 150, 70)
    }
}
local t5 = {
    U16VoCaptain01 = { "Captain", "Welcome aboard, crew." },
    U16VoMitex01 = { "mitex", "...Small hat." },
    U16VoCaptain02 = { "Captain", "Every crew needs a cook." },
    U16VoChef01 = { "Chef", "You catch it, I cook it!" },
    U16VoKatie01 = { "kkahtie", "Hey, that was mine!" },
    U16VoJojo01 = { "JoJo", "Again?!" },
    U16VoCaptain03 = { "Captain", "Not. This. One." },
    U16VoChef02 = { "Chef", "Mmm. Crispy." },
    U16VoCaptain04 = { "Captain", "...Who's there?" }
}
local v3 = Color3.new(0, 0, 0)
local v4 = UDim2.fromScale(0.22, 0.026)

return function(p1, p2) -- line: 92
    -- upvalues: Players (copy), SoundService (copy), UserInputService (copy), Kit (copy), Fx (copy), Poses (copy), Actors (copy), Prepare (copy), t1 (copy), t2 (copy), v2 (copy), t3 (copy), t4 (copy), t5 (copy), v3 (copy), v4 (copy)
    local v5 = p2

    p2 = p2 or {}
    v5 = p2

    local Parent = require(script.Parent.Parent)
    local LocalPlayer = Players.LocalPlayer
    local CurrentCamera = workspace.CurrentCamera
    local _CFrame = CurrentCamera.CFrame
    local Character = LocalPlayer.Character
    local v7 = Character

    if Character then
        v7 = Character:FindFirstChild("HumanoidRootPart")
        Character = Character:FindFirstChildOfClass("Humanoid")
    end

    if v7 and v7:IsA("BasePart") and Character and not v7.Anchored and not Character.SeatPart and Character.FloorMaterial ~= Enum.Material.Air then
        v7.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
        v7.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
        v7.Anchored = true

        local v8 = v7

        p1:Track(function() -- line: 105
            -- upvalues: v8 (copy)
            if v8.Parent then
                v8.Anchored = false
                v8.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            end
        end)
    end

    local Prepared = p2.Prepared
    local v9 = Prepared

    if not Prepared then
        p1.FadeFrame.BackgroundTransparency = 0
        v9 = Prepare(Parent)
        p1:Track(function() -- line: 117
            -- upvalues: v9 (ref)
            v9:Destroy()
        end)
    end

    local FadeFrame = LocalPlayer.PlayerScripts:FindFirstChild("WindController")

    Character = FadeFrame and FadeFrame:FindFirstChild("WindLines")

    if Character then
        local v10 = require(Character)
        local Enabled = v10.Enabled

        v10:SetEnabled(false)
        p1:Track(function() -- line: 127
            -- upvalues: v10 (copy), Enabled (copy)
            v10:SetEnabled(Enabled)
        end)
    end

    Fx.SetKeepAll(p2.FreezeAt ~= nil)
    p1:Track(function() -- line: 132
        -- upvalues: Fx (copy)
        Fx.SetKeepAll(false)
    end)

    local t6 = {
        Music = 0.32,
        SceneSound = "Update16Sound",
        D = p1,
        Args = p2,
        Set = v9,
        B = t2,
        Kit = Kit,
        Fx = Fx,
        Poses = Poses,
        Cutscene = Parent,
        Player = LocalPlayer,
        Camera = CurrentCamera,
        W = v9.SeaLevel,
        Off = v9.Off,
        Voice = t3,
        Speakers = t4,
        Home = _CFrame * v2,
        J = function(p3) -- J | line: 155
            -- upvalues: v9 (ref)
            return p3 + v9.Off
        end
    }
    local t7 = {
        T = 0,
        S = 0
    }

    t6.Clock = t7

    if p2.FreezeAt or p2.From or p2.FreezeList then
        p2.Clock = t7
    end

    local v11 = false

    function t6.Speed() -- line: 165
        -- upvalues: p1 (copy), v11 (ref)
        if v11 then
            return 0
        end

        return p1.TimeScale
    end

    local t8 = {}
    local t9 = {}
    local n2 = 0
    local v12 = false
    local n3 = 1

    function t6.At(p4, p5, p6) -- line: 173
        -- upvalues: t8 (copy), n2 (ref), v12 (ref), n3 (ref)
        n2 += 1

        local t10 = {
            At = p4,
            Fn = p5,
            Setup = p6 == true,
            Order = n2
        }

        if not v12 then
            table.insert(t8, t10)

            return
        end

        local v13 = #t8 + 1

        for i = n3, #t8 do
            if p4 < t8[i].At then
                v13 = i
                break
            end
        end

        table.insert(t8, v13, t10)
    end

    function t6.Every(p7) -- line: 189
        -- upvalues: t9 (copy)
        table.insert(t9, p7)

        return function() -- line: 191
            -- upvalues: p7 (copy), t9 (copy)
            local v15 = table.find(t9, p7)

            if v15 then
                table.remove(t9, v15)
            end
        end
    end

    local t11 = {}
    local t12 = {}
    local t13 = {}

    local function blurPulse(p8, p9) -- line: 201
        -- upvalues: t13 (copy)
        table.insert(t13, {
            Start = os.clock(),
            Size = p8,
            Time = math.max(p9, 0.01)
        })
    end

    local function pulseBlur(p10) -- line: 204
        -- upvalues: t13 (copy)
        local v16 = #t13
        local n4 = 0

        for i = v16, 1, -1 do
            local v17 = t13[i]
            local v18 = (p10 - v17.Start) / v17.Time

            if v18 >= 1 then
                table.remove(t13, i)
            else
                n4 = math.max(n4, v17.Size * (1 - v18) * (1 - v18))
            end
        end

        return n4
    end

    local function isCovered(p11) -- line: 217
        -- upvalues: t11 (copy)
        for _, v20 in ipairs(t11) do
            if math.abs(v20 - p11) < 0.02 then
                return true
            end
        end

        return false
    end

    local function whipAt(p12) -- line: 225
        -- upvalues: t12 (copy)
        for _, v22 in ipairs(t12) do
            local v23 = v22.At - p12

            if v23 > 0 and v23 <= 0.16 then
                local v24 = 1 - v23 / 0.16

                return v22.Angle * v24 * v24, 20 * v24
            end

            local v25 = p12 - v22.At

            if v25 >= 0 and v25 < 0.24 then
                local v26 = 1 - (1 - v25 / 0.24) ^ 3

                return -v22.Angle * (1 - v26), 20 * (1 - v26)
            end
        end

        return 0, 0
    end

    local function softCut() -- line: 240
        -- upvalues: t13 (copy)
        table.insert(t13, {
            Size = 6,
            Time = 0.22,
            Start = os.clock()
        })
    end

    function t6.Shot(p13, p14) -- line: 243
        -- upvalues: p1 (copy), CurrentCamera (copy), t6 (copy), t7 (copy), t11 (copy), t13 (copy), whipAt (copy)
        t6.At(p13, function() -- line: 244
            -- upvalues: p13 (copy), p14 (copy), p1 (copy), CurrentCamera (copy), t7 (copy), t11 (copy), t13 (copy), whipAt (copy)
            local v27 = false
            local v28

            for _, v29 in ipairs(t11) do
                if math.abs(v29 - p13) < 0.02 then
                    v28 = true
                    v27 = true
                    break
                end
            end

            if not v27 then
                v28 = false
            end

            if not v28 then
                table.insert(t13, {
                    Size = 6,
                    Time = 0.22,
                    Start = os.clock()
                })
            end

            p1:Shot(function() -- line: 248
                -- upvalues: p13 (copy), p14 (copy), CurrentCamera (copy), t7 (copy), whipAt (copy)
                local v31, v32 = p14(t7.T - p13)

                if v32 then
                    local ViewportSize = CurrentCamera.ViewportSize
                    local v33 = ViewportSize.X / math.max(ViewportSize.Y, 1)

                    if v33 < 1.7777777777777777 then
                        v32 = math.min(100, math.deg((math.atan(math.tan(math.rad(v32) / 2) * 1.7777777777777777 / v33))) * 2)
                    end
                end

                local v38 = whipAt(t7.T)

                if v38 ~= 0 then
                    v31 *= CFrame.Angles(0, v38, 0)
                end

                return v31, v32
            end)
        end)
    end

    function t6.Whip(p15, p16, p17) -- line: 265
        -- upvalues: t6 (copy), t11 (copy), t12 (copy), Kit (copy)
        local v39 = p17 or 40

        table.insert(t12, {
            At = p15,
            Angle = v39 * (p16 or 1) * Kit.RAD
        })
        table.insert(t11, p15)
        t6.At(p15 - 0.14, function() -- line: 269
            -- upvalues: v39 (copy), t6 (copy)
            t6.Sfx("Swoosh", 0.45, v39 > 0 and 1.15 or 0.9)
        end)
    end

    function t6.Dip(p18, p19, p20) -- line: 273
        -- upvalues: p1 (copy), t6 (copy), t11 (copy), v3 (copy)
        table.insert(t11, p18)
        t6.At(p18 - p19, function() -- line: 275
            -- upvalues: p19 (copy), p1 (copy), v3 (copy)
            p1:Fade(0, p19, v3)
        end)
        t6.At(p18, function() -- line: 278
            -- upvalues: p20 (copy), p1 (copy), v3 (copy)
            p1:Fade(1, p20, v3)
        end, true)
    end

    function t6.Flash(p21, p22, p23, p24) -- line: 282
        -- upvalues: p1 (copy), t6 (copy), t11 (copy), v3 (copy)
        table.insert(t11, p21)
        t6.At(p21 - p23, function() -- line: 284
            -- upvalues: p22 (copy), p23 (copy), p1 (copy)
            p1:Fade(0, p23, p22)
        end)
        t6.At(p21, function() -- line: 287
            -- upvalues: p22 (copy), p24 (copy), p1 (copy)
            p1:Fade(1, p24, p22)
        end, true)
        t6.At(p21 + p24 + 0.05, function() -- line: 290
            -- upvalues: p1 (copy), v3 (copy)
            if p1.FadeFrame.BackgroundTransparency > 0.99 then
                p1.FadeFrame.BackgroundColor3 = v3
            end
        end, true)
    end

    local v40 = false

    t6.Every(function(p25) -- line: 297
        -- upvalues: p1 (copy), pulseBlur (copy), whipAt (copy), v40 (ref)
        local _, v41 = whipAt(p25)
        local v43 = math.max(v41, (pulseBlur(os.clock())))

        if p1.BlurFx and (v43 > 0 or v40) then
            p1.BlurFx.Size = v43
            v40 = v43 > 0
        end
    end)

    local v44 = false

    function t6.Skipped() -- line: 308
        -- upvalues: v44 (ref)
        return v44
    end

    local TextButton
    local v45 = true

    local function finishSkip(p26) -- line: 314
        -- upvalues: p1 (copy), v9 (ref), t6 (copy), TextButton (ref), v45 (ref), SoundService (copy)
        v45 = false

        if TextButton then
            TextButton:Destroy()
            TextButton = nil
        end

        if t6.Cleanup then
            for _, v46 in ipairs(t6.Cleanup) do
                pcall(v46)
            end
        end

        if not p26 then
            return
        end

        if p1.BlurFx then
            p1.BlurFx.Size = 0
        end

        for _, descendant in ipairs(SoundService:GetDescendants()) do
            if descendant:IsA("Sound") and descendant:GetAttribute("Update16Sound") then
                descendant:Destroy()
            end
        end

        p1:Muffle(false)
        p1:Atmosphere(nil)
        p1:Light(nil)
        p1:Sky(nil)
        v9:Destroy()
        p1.Folder:ClearAllChildren()

        for _, child in ipairs(p1.Gui:GetChildren()) do
            if child ~= p1.TopBar and child ~= p1.BottomBar and child ~= p1.FadeFrame then
                child:Destroy()
            end
        end
    end

    local function skip() -- line: 348
        -- upvalues: p1 (copy), t6 (copy), v11 (ref), v44 (ref), TextButton (ref), v45 (ref), SoundService (copy), Fx (copy), v3 (copy)
        local v47 = true

        if v44 or v11 then
        elseif v45 then
            v44 = true
            p1.Skipped = true

            if TextButton then
                TextButton.Active = false
                Fx.Tween(TextButton, 0.2, {
                    TextTransparency = 1,
                    BackgroundTransparency = 1
                })
            end

            v47 = false
        end

        if v47 then
            return
        end

        p1:Fade(0, 0.35, v3)

        for _, descendant in ipairs(SoundService:GetDescendants()) do
            if descendant:IsA("Sound") and descendant:GetAttribute("Update16Sound") then
                p1:FadeSound(descendant, 0, 0.35, true)
            end
        end

        if t6.OnSkip then
            for _, v48 in ipairs(t6.OnSkip) do
                pcall(v48)
            end
        end
    end

    if p1.Gui and not p2.FreezeAt then
        local v49 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
        local TextButton2 = Instance.new("TextButton")

        TextButton2.Name = "Skip"
        TextButton2.AnchorPoint = Vector2.new(1, 0)
        TextButton2.Position = UDim2.fromScale(0.985, 0.025)
        TextButton2.Size = UDim2.fromScale(0.3, 0.05)
        TextButton2.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
        TextButton2.BackgroundTransparency = 1
        TextButton2.AutoButtonColor = false
        TextButton2.Font = Enum.Font.FredokaOne
        TextButton2.TextScaled = true
        TextButton2.Text = v49 and "Tap to Skip" or "Click to Skip"
        TextButton2.TextColor3 = Color3.new(1, 1, 1)
        TextButton2.TextTransparency = 1
        TextButton2.Modal = true
        TextButton2.ZIndex = 20
        TextButton2.Parent = p1.Gui

        local delay = Instance.new("UIAspectRatioConstraint")

        delay.AspectRatio = 3.6
        delay.DominantAxis = Enum.DominantAxis.Height
        delay.Parent = TextButton2
        delay = Instance.new("UICorner")
        delay.CornerRadius = UDim.new(0.5, 0)
        delay.Parent = TextButton2
        delay = Instance.new("UIPadding")
        delay.PaddingTop = UDim.new(0.2, 0)
        delay.PaddingBottom = UDim.new(0.2, 0)
        delay.PaddingLeft = UDim.new(0.1, 0)
        delay.PaddingRight = UDim.new(0.1, 0)
        delay.Parent = TextButton2

        local UIStroke = Instance.new("UIStroke")

        UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        UIStroke.Color = Color3.new(1, 1, 1)
        UIStroke.Thickness = 1.5
        UIStroke.Transparency = 1
        UIStroke.Parent = TextButton2
        TextButton = TextButton2
        task.delay(0.8, function() -- line: 408
            -- upvalues: v44 (ref), TextButton2 (copy), UIStroke (copy), Fx (copy)
            if TextButton2.Parent and not v44 then
                Fx.Tween(TextButton2, 0.4, {
                    TextTransparency = 0.1,
                    BackgroundTransparency = 0.45
                })
                Fx.Tween(UIStroke, 0.4, {
                    Transparency = 0.7
                })
            end
        end)
        TextButton2.MouseEnter:Connect(function() -- line: 414
            -- upvalues: v44 (ref), TextButton2 (copy), Fx (copy)
            if not v44 then
                Fx.Tween(TextButton2, 0.12, {
                    BackgroundTransparency = 0.2
                })
            end
        end)
        TextButton2.MouseLeave:Connect(function() -- line: 419
            -- upvalues: v44 (ref), TextButton2 (copy), Fx (copy)
            if not v44 then
                Fx.Tween(TextButton2, 0.12, {
                    BackgroundTransparency = 0.45
                })
            end
        end)
        TextButton2.Activated:Connect(skip)
        p1:Track(UserInputService.InputBegan:Connect(function(p27) -- line: 425
            -- upvalues: skip (copy)
            if p27.KeyCode == Enum.KeyCode.ButtonB then
                skip()
            end
        end))
    end

    t6.Cleanup = {}
    t6.OnSkip = {}

    local Streak = LocalPlayer:GetAttribute("Streak")

    if p1.Gui and type(Streak) == "number" and Streak > 0 then
        local TextLabel = Instance.new("TextLabel")

        TextLabel.Name = "StreakPaused"
        TextLabel.BackgroundTransparency = 1
        TextLabel.AnchorPoint = Vector2.new(1, 0.5)
        TextLabel.Position = UDim2.fromScale(0.985, 0.945)
        TextLabel.Size = v4
        TextLabel.Font = Enum.Font.FredokaOne
        TextLabel.TextScaled = true
        TextLabel.TextXAlignment = Enum.TextXAlignment.Right
        TextLabel.Text = "Your streak is paused"
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.TextTransparency = 1
        TextLabel.ZIndex = 8
        TextLabel.Parent = p1.Gui
        p1:Track(TextLabel)

        local UIStroke = Instance.new("UIStroke")

        UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
        UIStroke.Thickness = 0.08
        UIStroke.Color = Color3.fromRGB(8, 8, 12)
        UIStroke.Transparency = 1
        UIStroke.Parent = TextLabel
        task.delay(0.8, function() -- line: 460
            -- upvalues: v44 (ref), TextLabel (copy), UIStroke (copy), Fx (copy)
            if TextLabel.Parent and not v44 then
                Fx.Tween(TextLabel, 0.4, {
                    TextTransparency = 0.3
                })
                Fx.Tween(UIStroke, 0.4, {
                    Transparency = 0.45
                })
            end
        end)
        t6.At(t2.End - 0.3, function() -- line: 466
            -- upvalues: TextLabel (copy), UIStroke (copy), Fx (copy)
            Fx.Tween(TextLabel, 0.3, {
                TextTransparency = 1
            })
            Fx.Tween(UIStroke, 0.3, {
                Transparency = 1
            })
        end)
    end

    local Music = SoundService:FindFirstChild("Music")

    if Music and Music:IsA("SoundGroup") then
        local Volume = Music.Volume

        Fx.Tween(Music, 0.5, {
            Volume = 0
        })
        p1:Track(function() -- line: 478
            -- upvalues: Music (copy), Volume (copy), Fx (copy)
            Fx.Tween(Music, 1.5, {
                Volume = Volume
            })
        end)
    end

    local Cutscene = SoundService:FindFirstChild("Cutscene")
    local SFX = SoundService:FindFirstChild("SFX")

    if Cutscene and Cutscene:IsA("SoundGroup") then
        local Volume = Cutscene.Volume

        Cutscene.Volume = if SFX and SFX:IsA("SoundGroup") then SFX.Volume else Volume
        p1:Track(function() -- line: 489
            -- upvalues: Cutscene (copy), Volume (copy)
            Cutscene.Volume = Volume
        end)
    end

    local n5 = 0
    local t18 = {}
    local t19 = {}
    local t20 = {}

    function t6.Sfx(p28, p29, p30, p31) -- line: 497
        -- upvalues: p1 (copy), v44 (ref), n5 (ref), t18 (ref), t3 (copy)
        if v44 then
            return nil
        end

        local v53 = p1:Sound(p28, (p30 or 1) * (if p1.TimeScale < 0.9 then 0.65 else 1), p29)

        if v53 then
            v53:SetAttribute("Update16Sound", true)

            if p31 then
                v53.TimePosition = p31
            end

            if not t3[p28] then
                if n5 > 0 then
                    v53.Volume *= 0.55
                end

                table.insert(t18, v53)
            end
        end

        return v53
    end

    local v54
    local n6 = 0

    local function ducked(p32) -- line: 518
        -- upvalues: n5 (ref)
        if n5 > 0 then
            return p32 * 0.4
        end

        return p32
    end

    local function ringOut(p33, p34) -- line: 521
        -- upvalues: p1 (copy), Cutscene (copy), SFX (copy), Fx (copy)
        local _ipairs = ipairs
        local t22 = {
            p1.Trash,
            p1.Loops or {}
        }

        for _, v56 in _ipairs(t22) do
            local v57 = table.find(v56, p33)

            if v57 then
                table.remove(v56, v57)
            end
        end

        p33:SetAttribute("Update16Sound", nil)
        p33.Looped = false

        if p33.SoundGroup == Cutscene and SFX and SFX:IsA("SoundGroup") then
            p33.SoundGroup = SFX
        end

        Fx.Tween(p33, p34, {
            Volume = 0
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut).Completed:Once(function() -- line: 534
            -- upvalues: p33 (copy)
            p33:Destroy()
        end)
    end

    function t6.PlayMusic(p35, p36, p37, p38) -- line: 538
        -- upvalues: p1 (copy), v44 (ref), Cutscene (copy), n5 (ref), v54 (ref), n6 (ref)
        if v54 then
            p1:FadeSound(v54, 0, math.max(0.25, p38 or 0), true)
        end

        v54 = nil
        n6 = p36

        if v44 then
            return
        end

        v54 = p1:Loop(p35, if p38 then 0 elseif n5 > 0 then p36 * 0.4 else p36, 1, p37)

        if v54 then
            v54:SetAttribute("Update16Sound", true)

            if Cutscene and Cutscene:IsA("SoundGroup") then
                v54.SoundGroup = Cutscene
            end

            if p38 then
                p1:FadeSound(v54, if n5 > 0 then p36 * 0.4 else p36, p38)
            end
        end
    end

    function t6.MusicTo(p39, p40) -- line: 558
        -- upvalues: p1 (copy), n5 (ref), v54 (ref), n6 (ref)
        n6 = p39

        if not v54 then
            return
        end

        p1:FadeSound(v54, if n5 > 0 then p39 * 0.4 else p39, p40)
    end

    function t6.MusicStop() -- line: 564
        -- upvalues: v54 (ref)
        if v54 then
            v54:Stop()
        end

        v54 = nil
    end

    function t6.MusicTail(p41) -- line: 570
        -- upvalues: v54 (ref), ringOut (copy)
        if v54 then
            ringOut(v54, p41)
        end

        v54 = nil
    end

    local Frame

    local function dropCaption(p42, p43) -- line: 580
        -- upvalues: Frame (ref), Fx (copy)
        if Frame == p42 then
            Frame = nil
        end

        for _, descendant in ipairs(p42:GetDescendants()) do
            if descendant:IsA("TextLabel") then
                Fx.Tween(descendant, p43, {
                    TextTransparency = 1
                })
            elseif descendant:IsA("UIStroke") then
                Fx.Tween(descendant, p43, {
                    Transparency = 1
                })
            end
        end

        task.delay(p43 + 0.05, function() -- line: 591
            -- upvalues: p42 (copy)
            p42:Destroy()
        end)
    end

    local function showCaption(p44, p45, p46, p47) -- line: 595
        -- upvalues: p1 (copy), v44 (ref), Frame (ref), dropCaption (copy), Fx (copy)
        if not p1.Gui or v44 then
            return
        elseif Frame then
            dropCaption(Frame, 0.15)
        end

        local Frame2 = Instance.new("Frame")

        Frame2.Name = "Caption"
        Frame2.BackgroundTransparency = 1
        Frame2.Size = UDim2.fromScale(1, 1)
        Frame2.ZIndex = 8
        Frame2.Parent = p1.Gui
        Frame = Frame2

        local TextLabel = Instance.new("TextLabel")

        TextLabel.Name = "Speaker"
        TextLabel.BackgroundTransparency = 1
        TextLabel.AnchorPoint = Vector2.new(0.5, 1)
        TextLabel.Position = UDim2.fromScale(0.5, 0.922)
        TextLabel.Size = UDim2.fromScale(0.4, 0.036)
        TextLabel.Font = Enum.Font.FredokaOne
        TextLabel.TextScaled = true
        TextLabel.Text = p44
        TextLabel.TextColor3 = p45
        TextLabel.TextTransparency = 1
        TextLabel.ZIndex = 9
        TextLabel.Parent = Frame2

        local UIStroke = Instance.new("UIStroke")

        UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
        UIStroke.Thickness = 0.09
        UIStroke.Color = Color3.fromRGB(8, 8, 12)
        UIStroke.Transparency = 1
        UIStroke.Parent = TextLabel

        local UIScale = Instance.new("UIScale")

        UIScale.Scale = 0.35
        UIScale.Parent = TextLabel
        Fx.Tween(UIScale, 0.32, {
            Scale = 1
        }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        Fx.Tween(TextLabel, 0.12, {
            TextTransparency = 0
        })
        Fx.Tween(UIStroke, 0.12, {
            Transparency = 0.1
        })

        local TextLabel2 = Instance.new("TextLabel")

        TextLabel2.Name = "Line"
        TextLabel2.BackgroundTransparency = 1
        TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel2.Position = UDim2.fromScale(0.5, 0.9516)
        TextLabel2.Size = UDim2.fromScale(0.86, 0.0484)
        TextLabel2.Font = Enum.Font.FredokaOne
        TextLabel2.TextScaled = true
        TextLabel2.Text = p46
        TextLabel2.TextColor3 = Color3.new(1, 1, 1)
        TextLabel2.MaxVisibleGraphemes = 0
        TextLabel2.ZIndex = 9
        TextLabel2.Parent = Frame2

        local UIStroke2 = Instance.new("UIStroke")

        UIStroke2.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        UIStroke2.LineJoinMode = Enum.LineJoinMode.Miter
        UIStroke2.Thickness = 0.05
        UIStroke2.Color = Color3.fromRGB(8, 8, 12)
        UIStroke2.Transparency = 0.2
        UIStroke2.Parent = TextLabel2

        local v66 = utf8.len(p46) or #p46
        local v70 = math.max(0.2, (math.min(p47 * 0.75, v66 * 0.045)))
        local NumberValue = Instance.new("NumberValue")

        NumberValue.Parent = TextLabel2
        NumberValue.Changed:Connect(function(p48) -- line: 661
            -- upvalues: TextLabel2 (copy)
            TextLabel2.MaxVisibleGraphemes = math.floor(p48 + 0.5)
        end)
        task.delay(0.08, function() -- line: 664
            -- upvalues: TextLabel2 (copy), v66 (copy), v70 (copy), NumberValue (copy), Fx (copy)
            if TextLabel2.Parent then
                Fx.Tween(NumberValue, v70, {
                    Value = v66
                }, Enum.EasingStyle.Linear)
            end
        end)
        task.delay(math.max(p47 + 1.2, 1 + v66 * 0.055, 2.2), function() -- line: 669
            -- upvalues: Frame2 (copy), dropCaption (copy)
            if Frame2.Parent then
                dropCaption(Frame2, 0.35)
            end
        end)
    end

    function t6.DropCaption(p49) -- line: 675
        -- upvalues: Frame (ref), dropCaption (copy)
        if Frame then
            dropCaption(Frame, p49 or 0.2)
        end
    end

    t6.Caption = showCaption

    function t6.Rumble(p50) -- line: 682
        -- upvalues: p1 (copy), v44 (ref)
        if not v44 then
            local function v74() -- line: 686
                -- upvalues: p50 (copy), p1 (copy)
                local HapticEffect = Instance.new("HapticEffect")

                HapticEffect.Type = p50
                HapticEffect.Parent = p1.Folder
                HapticEffect:Play()
                task.delay(2, function() -- line: 691
                    -- upvalues: HapticEffect (copy)
                    HapticEffect:Destroy()
                end)
            end

            pcall(v74)
        end
    end

    function t6.Say(p51, p52) -- line: 696
        -- upvalues: p1 (copy), t6 (copy), v44 (ref), n5 (ref), t18 (ref), t19 (copy), t20 (copy), v54 (ref), n6 (ref), showCaption (copy), t3 (copy), t4 (copy), t5 (copy)
        local v75 = t6.Sfx(p51, (p52 or 1) * 1.35)
        local v76 = t3[p51]

        if not (v75 and v76) then
            return v75
        end

        local v77 = t5[p51]

        if v77 then
            local v78 = t4[v77[1]]

            showCaption(v78.Name, v78.Color, v77[2], (v76.End - v76.Start) / v75.PlaybackSpeed)
        end

        n5 += 1

        if v54 then
            p1:FadeSound(v54, n6 * 0.4, 0.12)
        end

        local t23 = {}

        for _, v80 in ipairs(t18) do
            if v80.Parent and v80.IsPlaying then
                table.insert(t23, v80)

                if n5 == 1 then
                    p1:FadeSound(v80, v80.Volume * 0.55, 0.12)
                end
            end
        end

        t18 = t23

        if n5 == 1 then
            for v81, v82 in pairs(t19) do
                p1:FadeSound(v82, (t20[v81] or v82.Volume) * 0.55, 0.12)
            end
        end

        task.delay(v76.End / v75.PlaybackSpeed, function() -- line: 726
            -- upvalues: p1 (copy), v44 (ref), n5 (ref), t19 (copy), t20 (copy), v54 (ref), n6 (ref)
            n5 -= 1

            if n5 == 0 and not v44 then
                if v54 then
                    p1:FadeSound(v54, n6, 0.4)
                end

                for v85, v86 in pairs(t19) do
                    if t20[v85] then
                        p1:FadeSound(v86, t20[v85], 0.4)
                    end
                end
            end
        end)

        return v75
    end

    function t6.Line(p53, p54, p55) -- line: 741
        -- upvalues: t6 (copy), t3 (copy)
        local v87 = t3[p54]

        t6.At(p53 - (if v87 then v87.Start else 0), function() -- line: 743
            -- upvalues: p54 (copy), p55 (copy), t6 (copy)
            t6.Say(p54, p55)
        end)
    end

    function t6.Bed(p56, p57, p58) -- line: 747
        -- upvalues: p1 (copy), t6 (copy), v44 (ref), t19 (copy), t20 (copy)
        if v44 then
            return nil
        end

        if t19[p56] then
            t6.Unbed(p56, 0.1)
        end

        local v89 = p1:Loop(p56, if p58 then 0 else p57)

        if v89 then
            v89:SetAttribute("Update16Sound", true)

            if p58 then
                p1:FadeSound(v89, p57, p58)
            end
        end

        t19[p56] = v89
        t20[p56] = p57

        return v89
    end

    function t6.Unbed(p59, p60) -- line: 765
        -- upvalues: p1 (copy), t19 (copy), t20 (copy)
        local v90 = t19[p59]

        t19[p59] = nil
        t20[p59] = nil

        if v90 then
            p1:FadeSound(v90, 0, p60, true)
        end
    end

    function t6.Beds() -- line: 773
        -- upvalues: t19 (copy)
        return t19
    end

    function t6.Tail(p61, p62) -- line: 776
        -- upvalues: t19 (copy), t20 (copy), ringOut (copy)
        local v91 = t19[p61]

        t19[p61] = nil
        t20[p61] = nil

        if v91 then
            ringOut(v91, p62)
        end
    end

    function t6.Title(p63, p64, p65) -- line: 784
        -- upvalues: p1 (copy), t6 (copy), t7 (copy)
        if t6.DropCaption then
            t6.DropCaption(0.2)
        end

        t6.Sfx("Swoosh", 0.55, 0.9)
        t6.Sfx("U9TitleHit", 0.6, 1)

        local v92 = p1:Title(p63, p64, p65, {
            Slam = true
        })
        local v93

        for _, v94 in ipairs(p1.Gui and p1.Gui:GetChildren() or {}) do
            if v94.Name == "Title" and v94:IsA("Frame") then
                v93 = v94
            end
        end

        if v93 then
            v93.Position = UDim2.fromScale(0.5, 0.93)

            for _, descendant in ipairs(v93:GetDescendants()) do
                if descendant:IsA("UIStroke") then
                    descendant.Thickness = 0.1
                    descendant.LineJoinMode = Enum.LineJoinMode.Miter
                end
            end
        end

        local T = t7.T

        return function(p66) -- line: 807
            -- upvalues: v92 (copy), T (copy), t7 (copy)
            local v95 = 2 - (t7.T - T)

            if v95 > 0 then
                task.delay(v95, function() -- line: 810
                    -- upvalues: p66 (copy), v92 (copy)
                    if v92 then
                        v92(p66)
                    end
                end)
            elseif v92 then
                v92(p66)
            end
        end
    end

    function t6.TimeCard(p67, p68, p69) -- line: 820
        -- upvalues: p1 (copy), t6 (copy), t7 (copy), Kit (copy)
        if p1.Gui then
            local TextLabel = Instance.new("TextLabel")

            TextLabel.Name = "TimeCard"
            TextLabel.BackgroundTransparency = 1
            TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            TextLabel.Position = UDim2.fromScale(0.5, 0.24)
            TextLabel.Size = UDim2.fromScale(0.6, 0.075)
            TextLabel.Font = Enum.Font.FredokaOne
            TextLabel.TextScaled = true
            TextLabel.Text = p67
            TextLabel.TextColor3 = Color3.new(1, 1, 1)
            TextLabel.TextTransparency = 1
            TextLabel.ZIndex = 12
            TextLabel.Parent = p1.Gui

            local UIStroke = Instance.new("UIStroke")

            UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
            UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
            UIStroke.Thickness = 0.1
            UIStroke.Color = Color3.fromRGB(8, 8, 12)
            UIStroke.Transparency = 1
            UIStroke.Parent = TextLabel
            p1:Track(TextLabel)

            local v96 = t7.T + p68
            local v97

            v97 = t6.Every(function(p70) -- line: 847
                -- upvalues: p69 (copy), TextLabel (copy), UIStroke (copy), v96 (copy), v97 (ref), Kit (copy)
                local v98 = Kit.smooth((p70 - v96) / 0.4)
                local v99 = Kit.smooth((p70 - v96 - p69) / 0.35)

                TextLabel.TextTransparency = 1 - v98 * (1 - v99)
                UIStroke.Transparency = TextLabel.TextTransparency

                if v99 >= 1 then
                    v97()
                    TextLabel:Destroy()
                end
            end)
        end
    end

    local GradeFx = p1.GradeFx
    local v100, v101

    v101 = if GradeFx then GradeFx.Brightness else 0

    function t6.Grade(p71, p72) -- line: 861
        -- upvalues: GradeFx (copy), v100 (ref), v101 (ref), Fx (copy)
        if v100 then
            v100:Cancel()
        end

        v101 = p71.Brightness or v101

        if GradeFx then
            v100 = Fx.Tween(GradeFx, p72, p71)
        end
    end

    function t6.Punch(p73, p74, p75) -- line: 870
        -- upvalues: t13 (copy), GradeFx (copy), v100 (ref), v101 (ref), Fx (copy)
        p75 = p75 or 0.6

        if p74 > 0 then
            table.insert(t13, {
                Start = os.clock(),
                Size = p74,
                Time = math.max(p75, 0.01)
            })
        end

        local v103 = v100 and v100.PlaybackState == Enum.PlaybackState.Playing

        if GradeFx and p73 ~= 0 and not v103 then
            GradeFx.Brightness = v101 + p73
            Fx.Tween(GradeFx, p75, {
                Brightness = v101
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end
    end

    function t6.Park(p76) -- line: 881
        -- upvalues: v9 (ref)
        if p76 and p76:IsA("Model") then
            p76:PivotTo(v9.Park)
        end
    end

    p1:HoldDaylight()
    p1:HoldWeather()

    local t25 = {}
    local v105 = setmetatable(t25, {
        __mode = "k"
    })
    local t26 = {}
    local v106 = false

    local function ours(p77) -- line: 893
        -- upvalues: p1 (copy), v9 (ref)
        return p77:IsDescendantOf(v9.Folder) or p77:IsDescendantOf(p1.Folder)
    end

    local function hideGui(p78) -- line: 896
        -- upvalues: p1 (copy), v9 (ref), v105 (copy), t26 (copy), v106 (ref)
        if not (p78:IsA("BillboardGui") or p78:IsA("SurfaceGui")) or v105[p78] ~= nil or not p78.Enabled or p78:IsDescendantOf(v9.Folder) or p78:IsDescendantOf(p1.Folder) then
            return
        end

        v105[p78] = true
        v106 = true
        p78.Enabled = false
        v106 = false
        table.insert(t26, p78:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 904
            -- upvalues: p78 (copy), v105 (copy), v106 (ref)
            if v106 then
                return
            end

            v105[p78] = p78.Enabled

            if p78.Enabled then
                v106 = true
                p78.Enabled = false
                v106 = false
            end
        end))
    end

    for _, v108 in ipairs({
            workspace,
            LocalPlayer:FindFirstChildOfClass("PlayerGui")
        }) do
        for _, descendant in ipairs(v108:GetDescendants()) do
            hideGui(descendant)
        end

        table.insert(t26, v108.DescendantAdded:Connect(hideGui))
    end

    p1:Track(function() -- line: 922
        -- upvalues: v105 (copy), t26 (copy)
        for _, v109 in ipairs(t26) do
            v109:Disconnect()
        end

        for v110, v111 in pairs(v105) do
            if v110.Parent then
                v110.Enabled = v111
            end
        end
    end)

    local t27 = {
        WhaleEventView = true,
        WhaleEventFX = true,
        WhaleEventPresent = true,
        PlayerPets = true,
        PetFishing = true,
        JackEventView = true,
        JackEventFX = true,
        LeviathanEventFX = true,
        EventStage_Client = true,
        HorsemanPiecesLocal = true,
        TreasureBeamsLive = true,
        WraithEventView = true,
        WraithEventFX = true,
        HarpoonDiveSite = true,
        FishMergeLocal = true
    }

    local function liveHidden(p79) -- line: 938
        -- upvalues: t27 (copy)
        if t27[p79] == true or string.sub(p79, 1, 12) == "BossEventFX_" then
            return true
        end

        return string.sub(p79, -12) == "Model_Client"
    end

    local t28 = {}

    local function hidePart(p80) -- line: 943
        -- upvalues: t28 (copy)
        if not t28[p80] then
            if (p80:IsA("BasePart") or p80:IsA("Decal")) and p80.LocalTransparencyModifier < 1 then
                t28[p80] = {
                    Property = "LocalTransparencyModifier",
                    Set = 1,
                    Old = p80.LocalTransparencyModifier
                }
                p80.LocalTransparencyModifier = 1
            elseif (p80:IsA("ParticleEmitter") or p80:IsA("Beam") or p80:IsA("Trail") or p80:IsA("BillboardGui") or p80:IsA("Highlight")) and p80.Enabled then
                t28[p80] = {
                    Property = "Enabled",
                    Old = true,
                    Set = false
                }
                p80.Enabled = false
            end
        end
    end

    local function hide(p81) -- line: 955
        -- upvalues: hidePart (copy)
        hidePart(p81)

        for _, descendant in ipairs(p81:GetDescendants()) do
            hidePart(descendant)
        end
    end

    local function check(p82) -- line: 961
        -- upvalues: p1 (copy), t27 (copy), hidePart (copy), hide (copy)
        local Name = p82.Name

        if t27[Name] ~= true and string.sub(Name, 1, 12) ~= "BossEventFX_" and string.sub(Name, -12) ~= "Model_Client" then
            return
        end

        hidePart(p82)

        for _, descendant in ipairs(p82:GetDescendants()) do
            hidePart(descendant)
        end

        p1:Track(p82.DescendantAdded:Connect(function(p83) -- line: 964
            -- upvalues: hide (copy)
            task.defer(hide, p83)
        end))
    end

    for _, child in ipairs(workspace:GetChildren()) do
        check(child)
    end

    p1:Track(workspace.ChildAdded:Connect(check))
    p1:HideOthers()

    local World = workspace:FindFirstChild("World")
    local _ipairs = ipairs
    local ok = World and World:FindFirstChild("World 1")
    local result = v9 and v9.Folder
    local v112 = {
        ok,
        result
    }

    for _, v113 in _ipairs(v112) do
        local v114 = v113 and v113:FindFirstChild("LimitedRodDisplay", true)

        if v114 then
            hidePart(v114)

            for _, descendant in ipairs(v114:GetDescendants()) do
                hidePart(descendant)
            end
        end

        v114 = v113 and v113:FindFirstChild("NPC_Fathom", true)

        if v114 then
            hidePart(v114)

            for _, descendant in ipairs(v114:GetDescendants()) do
                hidePart(descendant)
            end
        end
    end

    p1:Track(function() -- line: 985
        -- upvalues: t28 (copy)
        for v115, v116 in pairs(t28) do
            if v115.Parent and v115[v116.Property] == v116.Set then
                v115[v116.Property] = v116.Old
            end
        end
    end)
    t6.Cast = {}

    for v117, v118 in pairs(v9.Cast) do
        v112 = Actors.Cast(t6, v117, v118)

        if v112 then
            t6.Cast[v117] = v112
        end
    end

    for v119, v120 in pairs(t6.Cast) do
        if v119 ~= "Captain" then
            for _, v121 in pairs(Poses) do
                if type(v121) == "table" and v121.Reach then
                    v120:Resolve(v121)
                end
            end
        end
    end

    function t6.Hero() -- line: 1010
        -- upvalues: t6 (copy), Actors (copy)
        if not t6.HeroRig then
            t6.HeroRig = Actors.Hero(t6)
        end

        return t6.HeroRig
    end

    t6.Crew = require(script.Crew)(t6)

    for _, v122 in ipairs(t1) do
        v112 = v122[1]

        local v123 = script:FindFirstChild(v112)

        if v123 then
            result = function() -- line: 1021
                -- upvalues: t6 (copy), v123 (copy)
                require(v123)(t6)
            end

            ok, result = pcall(result)

            if not ok then
                warn(string.format("[Cutscene] Update16 section %s: %s", v112, (tostring(result))))
            end
        end
    end

    if p2.FreezeAt then
        t6.At(p2.FreezeAt, function() -- line: 1031
            -- upvalues: p1 (copy), v11 (ref)
            v11 = true
            p1:SetTimeScale(0)
        end)
    end

    local n7 = 1

    if p2.FreezeList then
        for _, v124 in ipairs(p2.FreezeList) do
            t6.At(v124, function() -- line: 1039
                -- upvalues: v5 (ref), p1 (copy), v11 (ref), n7 (ref), v124 (copy)
                n7 = p1.TimeScale
                v11 = true
                p1:SetTimeScale(0)
                v5.Frozen = v124
            end)
        end
    end

    local v104 = v5.Continue or 0

    table.sort(t8, function(p84, p85) -- line: 1048
        if p84.At == p85.At then
            return p84.Order < p85.Order
        end

        return p84.At < p85.At
    end)
    v12 = true

    local v125

    if v5.From and v5.From > 0 then
        while t8[n3] and t8[n3].At < v5.From do
            v125 = t8[n3]
            n3 += 1

            if v125.Setup or v125.At == 0 then
                _ipairs = v125.Fn
                World, _ipairs = pcall(_ipairs)

                if not World then
                    warn(string.format("[Cutscene] Update16 setup cue %.2f: %s", v125.At, (tostring(_ipairs))))
                end
            end
        end

        t7.T = v5.From
        t7.S = v5.From
        p1:SetTimeScale(1)
        p1:Fade(1, 0.1)
    end

    p1:OnStep(function(p86, p87) -- line: 1071
        -- upvalues: t7 (copy), v11 (ref), t8 (copy), t9 (copy), n3 (ref), v44 (ref)
        if v44 then
            return
        end

        if not v11 then
            t7.T += p86
            t7.S += p87
        end

        while t8[n3] and t8[n3].At <= t7.T do
            local v126 = t8[n3]

            n3 += 1

            local Fn = v126.Fn
            local ok, result = pcall(Fn)

            if not ok then
                warn(string.format("[Cutscene] Update16 cue %.2f: %s", v126.At, (tostring(result))))
            end
        end

        local v127 = if v11 then 0 else p87

        for _, v128 in ipairs(table.clone(t9)) do
            if table.find(t9, v128) then
                local T, S = t7.T, t7.S
                local ok, result = pcall(v128, T, S, v127)

                if not ok then
                    local v129 = table.find(t9, v128)

                    if v129 then
                        table.remove(t9, v129)
                    end

                    warn(string.format("[Cutscene] Update16 updater at %.2f: %s", t7.T, (tostring(result))))
                end
            end
        end
    end)
    v125 = t2.End + 0.8

    while true do
        if not (t7.T < v125) or v44 then
            local v132 = v11

            if not v132 then
                break
            end
        end

        task.wait()

        if v5.FreezeList then
            if v11 and v104 < (v5.Continue or 0) then
                v104 = v5.Continue
                v11 = false
                v5.Frozen = nil
                p1:SetTimeScale(n7)
            end
        elseif v11 and t7.T >= v5.FreezeAt then
            World = os.clock() + (v5.FreezeHold or 30)

            while os.clock() < World and (not v5.Release or not v5.Release()) do
                task.wait(0.1)
            end

            break
        end
    end

    if v44 then
        task.wait(0.39999999999999997)
    end

    finishSkip(v44)
    p1:Shot(function() -- line: 1126
        -- upvalues: _CFrame (copy), v2 (copy)
        return _CFrame * v2
    end)
    task.wait()
    p1:GlideBack(1.2)
end
