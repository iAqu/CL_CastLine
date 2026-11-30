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
    { "Shrine", 22.4 },
    { "Casts", 11.6 },
    { "Raid", 14 },
    { "Also", 6.4 },
    { "Night", 16 },
    { "Teaser", 12 }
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
    U15VoJojo01 = {
        Start = 0.02,
        End = 2.4
    },
    U15VoKatie01 = {
        Start = 0.11,
        End = 1.8
    },
    U15VoMitex01 = {
        Start = 0.1,
        End = 0.98
    },
    U15VoCaptain01 = {
        Start = 0.02,
        End = 2.5
    },
    U15VoCaptain02 = {
        Start = 0.66,
        End = 1.5
    },
    U15VoMitex02 = {
        Start = 0.18,
        End = 1.9
    },
    U15VoCaptain03 = {
        Start = 0.19,
        End = 1.9
    },
    U15VoCaptain04 = {
        Start = 0.1,
        End = 0.9
    },
    U15VoCaptain05 = {
        Start = 0.18,
        End = 1.42
    },
    U15VoCaptain06 = {
        Start = 0.2,
        End = 1.69
    },
    U15VoMitex03 = {
        Start = 0.19,
        End = 1.34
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
    }
}
local t5 = {
    U15VoJojo01 = { "JoJo", "Thunder! Let's go!" },
    U15VoKatie01 = { "kkahtie", "Ooh, frosty!" },
    U15VoMitex01 = { "mitex", "...I'm big again." },
    U15VoCaptain01 = { "Captain", "Stand back, lads. This one's mine." },
    U15VoCaptain02 = { "Captain", "...Splash?" },
    U15VoMitex02 = { "mitex", "...It's Common." },
    U15VoCaptain03 = { "Captain", "...I meant to do that." },
    U15VoCaptain04 = { "Captain", "...You." },
    U15VoCaptain05 = { "Captain", "I'm gonna need a crew." },
    U15VoCaptain06 = { "Captain", "All hands on deck!" },
    U15VoMitex03 = { "mitex", "...Do we get hats?" }
}
local v3 = Color3.new(0, 0, 0)
local v4 = UDim2.fromScale(0.22, 0.026)

return function(p1, p2) -- line: 96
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

        p1:Track(function() -- line: 109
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
        p1:Track(function() -- line: 121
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
        p1:Track(function() -- line: 131
            -- upvalues: v10 (copy), Enabled (copy)
            v10:SetEnabled(Enabled)
        end)
    end

    Fx.SetKeepAll(p2.FreezeAt ~= nil)
    p1:Track(function() -- line: 136
        -- upvalues: Fx (copy)
        Fx.SetKeepAll(false)
    end)

    local t6 = {
        Music = 0.32,
        SceneSound = "Update15Sound",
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
        Speakers = t4
    }

    function t6.J(p3) -- line: 158
        -- upvalues: v9 (ref)
        return p3 + v9.Off
    end

    local t7 = {
        T = 0,
        S = 0
    }

    t6.Clock = t7

    if p2.FreezeAt or p2.From or p2.FreezeList then
        p2.Clock = t7
    end

    local v11 = false

    function t6.Speed() -- line: 168
        -- upvalues: p1 (copy), v11 (ref)
        if v11 then
            return 0
        end

        return p1.TimeScale
    end

    local t8 = {}
    local t9 = {}

    function t6.At(p4, p5, p6) -- line: 173
        -- upvalues: t8 (copy)
        table.insert(t8, {
            At = p4,
            Fn = p5,
            Setup = p6 == true,
            Order = #t8
        })
    end

    function t6.Every(p7) -- line: 176
        -- upvalues: t9 (copy)
        table.insert(t9, p7)

        return function() -- line: 178
            -- upvalues: p7 (copy), t9 (copy)
            local v12 = table.find(t9, p7)

            if v12 then
                table.remove(t9, v12)
            end
        end
    end

    local t11 = {}
    local t12 = {}
    local t13 = {}

    local function blurPulse(p8, p9) -- line: 188
        -- upvalues: t13 (copy)
        table.insert(t13, {
            Start = os.clock(),
            Size = p8,
            Time = math.max(p9, 0.01)
        })
    end

    local function pulseBlur(p10) -- line: 191
        -- upvalues: t13 (copy)
        local v13 = #t13
        local n2 = 0

        for i = v13, 1, -1 do
            local v14 = t13[i]
            local v15 = (p10 - v14.Start) / v14.Time

            if v15 >= 1 then
                table.remove(t13, i)
            else
                n2 = math.max(n2, v14.Size * (1 - v15) * (1 - v15))
            end
        end

        return n2
    end

    local function isCovered(p11) -- line: 204
        -- upvalues: t11 (copy)
        for _, v17 in ipairs(t11) do
            if math.abs(v17 - p11) < 0.02 then
                return true
            end
        end

        return false
    end

    local function whipAt(p12) -- line: 212
        -- upvalues: t12 (copy)
        for _, v19 in ipairs(t12) do
            local v20 = v19.At - p12

            if v20 > 0 and v20 <= 0.16 then
                local v21 = 1 - v20 / 0.16

                return v19.Angle * v21 * v21, 20 * v21
            end

            local v22 = p12 - v19.At

            if v22 >= 0 and v22 < 0.24 then
                local v23 = 1 - (1 - v22 / 0.24) ^ 3

                return -v19.Angle * (1 - v23), 20 * (1 - v23)
            end
        end

        return 0, 0
    end

    local function softCut() -- line: 227
        -- upvalues: t13 (copy)
        table.insert(t13, {
            Size = 6,
            Time = 0.22,
            Start = os.clock()
        })
    end

    function t6.Shot(p13, p14) -- line: 230
        -- upvalues: p1 (copy), CurrentCamera (copy), t6 (copy), t7 (copy), t11 (copy), t13 (copy), whipAt (copy)
        t6.At(p13, function() -- line: 231
            -- upvalues: p13 (copy), p14 (copy), p1 (copy), CurrentCamera (copy), t7 (copy), t11 (copy), t13 (copy), whipAt (copy)
            local v24 = false
            local v25

            for _, v26 in ipairs(t11) do
                if math.abs(v26 - p13) < 0.02 then
                    v25 = true
                    v24 = true
                    break
                end
            end

            if not v24 then
                v25 = false
            end

            if not v25 then
                table.insert(t13, {
                    Size = 6,
                    Time = 0.22,
                    Start = os.clock()
                })
            end

            p1:Shot(function() -- line: 235
                -- upvalues: p13 (copy), p14 (copy), CurrentCamera (copy), t7 (copy), whipAt (copy)
                local v28, v29 = p14(t7.T - p13)

                if v29 then
                    local ViewportSize = CurrentCamera.ViewportSize
                    local v30 = ViewportSize.X / math.max(ViewportSize.Y, 1)

                    if v30 < 1.7777777777777777 then
                        v29 = math.min(100, math.deg((math.atan(math.tan(math.rad(v29) / 2) * 1.7777777777777777 / v30))) * 2)
                    end
                end

                local v35 = whipAt(t7.T)

                if v35 ~= 0 then
                    v28 *= CFrame.Angles(0, v35, 0)
                end

                return v28, v29
            end)
        end)
    end

    function t6.Whip(p15, p16, p17) -- line: 252
        -- upvalues: t6 (copy), t11 (copy), t12 (copy), Kit (copy)
        local v36 = p17 or 40

        table.insert(t12, {
            At = p15,
            Angle = v36 * (p16 or 1) * Kit.RAD
        })
        table.insert(t11, p15)
        t6.At(p15 - 0.14, function() -- line: 256
            -- upvalues: v36 (copy), t6 (copy)
            t6.Sfx("Swoosh", 0.45, v36 > 0 and 1.15 or 0.9)
        end)
    end

    function t6.Dip(p18, p19, p20) -- line: 260
        -- upvalues: p1 (copy), t6 (copy), t11 (copy), v3 (copy)
        table.insert(t11, p18)
        t6.At(p18 - p19, function() -- line: 262
            -- upvalues: p19 (copy), p1 (copy), v3 (copy)
            p1:Fade(0, p19, v3)
        end)
        t6.At(p18, function() -- line: 265
            -- upvalues: p20 (copy), p1 (copy), v3 (copy)
            p1:Fade(1, p20, v3)
        end, true)
    end

    function t6.Flash(p21, p22, p23, p24) -- line: 269
        -- upvalues: p1 (copy), t6 (copy), t11 (copy), v3 (copy)
        table.insert(t11, p21)
        t6.At(p21 - p23, function() -- line: 271
            -- upvalues: p22 (copy), p23 (copy), p1 (copy)
            p1:Fade(0, p23, p22)
        end)
        t6.At(p21, function() -- line: 274
            -- upvalues: p22 (copy), p24 (copy), p1 (copy)
            p1:Fade(1, p24, p22)
        end, true)
        t6.At(p21 + p24 + 0.05, function() -- line: 277
            -- upvalues: p1 (copy), v3 (copy)
            if p1.FadeFrame.BackgroundTransparency > 0.99 then
                p1.FadeFrame.BackgroundColor3 = v3
            end
        end, true)
    end

    local v37 = false

    t6.Every(function(p25) -- line: 284
        -- upvalues: p1 (copy), pulseBlur (copy), whipAt (copy), v37 (ref)
        local _, v38 = whipAt(p25)
        local v40 = math.max(v38, (pulseBlur(os.clock())))

        if p1.BlurFx and (v40 > 0 or v37) then
            p1.BlurFx.Size = v40
            v37 = v40 > 0
        end
    end)

    local v41 = false

    function t6.Skipped() -- line: 295
        -- upvalues: v41 (ref)
        return v41
    end

    local TextButton
    local v42 = true

    local function finishSkip(p26) -- line: 301
        -- upvalues: p1 (copy), v9 (ref), t6 (copy), TextButton (ref), v42 (ref), SoundService (copy)
        v42 = false

        if TextButton then
            TextButton:Destroy()
            TextButton = nil
        end

        if t6.Cleanup then
            for _, v43 in ipairs(t6.Cleanup) do
                pcall(v43)
            end
        end

        if not p26 then
            return
        end

        if p1.BlurFx then
            p1.BlurFx.Size = 0
        end

        for _, descendant in ipairs(SoundService:GetDescendants()) do
            if descendant:IsA("Sound") and descendant:GetAttribute("Update15Sound") then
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

    local function skip() -- line: 335
        -- upvalues: p1 (copy), t6 (copy), v11 (ref), v41 (ref), TextButton (ref), v42 (ref), SoundService (copy), Fx (copy), v3 (copy)
        local v44 = true

        if v41 or v11 then
        elseif v42 then
            v41 = true
            p1.Skipped = true

            if TextButton then
                TextButton.Active = false
                Fx.Tween(TextButton, 0.2, {
                    TextTransparency = 1,
                    BackgroundTransparency = 1
                })
            end

            v44 = false
        end

        if v44 then
            return
        end

        p1:Fade(0, 0.35, v3)

        for _, descendant in ipairs(SoundService:GetDescendants()) do
            if descendant:IsA("Sound") and descendant:GetAttribute("Update15Sound") then
                p1:FadeSound(descendant, 0, 0.35, true)
            end
        end

        if t6.OnSkip then
            for _, v45 in ipairs(t6.OnSkip) do
                pcall(v45)
            end
        end
    end

    if p1.Gui and not p2.FreezeAt then
        local v46 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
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
        TextButton2.Text = v46 and "Tap to Skip" or "Click to Skip"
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
        task.delay(0.8, function() -- line: 395
            -- upvalues: v41 (ref), TextButton2 (copy), UIStroke (copy), Fx (copy)
            if TextButton2.Parent and not v41 then
                Fx.Tween(TextButton2, 0.4, {
                    TextTransparency = 0.1,
                    BackgroundTransparency = 0.45
                })
                Fx.Tween(UIStroke, 0.4, {
                    Transparency = 0.7
                })
            end
        end)
        TextButton2.MouseEnter:Connect(function() -- line: 401
            -- upvalues: v41 (ref), TextButton2 (copy), Fx (copy)
            if not v41 then
                Fx.Tween(TextButton2, 0.12, {
                    BackgroundTransparency = 0.2
                })
            end
        end)
        TextButton2.MouseLeave:Connect(function() -- line: 406
            -- upvalues: v41 (ref), TextButton2 (copy), Fx (copy)
            if not v41 then
                Fx.Tween(TextButton2, 0.12, {
                    BackgroundTransparency = 0.45
                })
            end
        end)
        TextButton2.Activated:Connect(skip)
        p1:Track(UserInputService.InputBegan:Connect(function(p27) -- line: 412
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
        task.delay(0.8, function() -- line: 447
            -- upvalues: v41 (ref), TextLabel (copy), UIStroke (copy), Fx (copy)
            if TextLabel.Parent and not v41 then
                Fx.Tween(TextLabel, 0.4, {
                    TextTransparency = 0.3
                })
                Fx.Tween(UIStroke, 0.4, {
                    Transparency = 0.45
                })
            end
        end)
        t6.At(t2.End - 0.3, function() -- line: 453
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
        p1:Track(function() -- line: 465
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
        p1:Track(function() -- line: 476
            -- upvalues: Cutscene (copy), Volume (copy)
            Cutscene.Volume = Volume
        end)
    end

    local n3 = 0
    local t18 = {}
    local t19 = {}
    local t20 = {}

    function t6.Sfx(p28, p29, p30, p31) -- line: 484
        -- upvalues: p1 (copy), v41 (ref), n3 (ref), t18 (ref), t3 (copy)
        if v41 then
            return nil
        end

        local v50 = p1:Sound(p28, (p30 or 1) * (if p1.TimeScale < 0.9 then 0.65 else 1), p29)

        if v50 then
            v50:SetAttribute("Update15Sound", true)

            if p31 then
                v50.TimePosition = p31
            end

            if not t3[p28] then
                if n3 > 0 then
                    v50.Volume *= 0.55
                end

                table.insert(t18, v50)
            end
        end

        return v50
    end

    local v51
    local n4 = 0

    local function ducked(p32) -- line: 505
        -- upvalues: n3 (ref)
        if n3 > 0 then
            return p32 * 0.4
        end

        return p32
    end

    local function ringOut(p33, p34) -- line: 508
        -- upvalues: p1 (copy), Cutscene (copy), SFX (copy), Fx (copy)
        local _ipairs = ipairs
        local t22 = {
            p1.Trash,
            p1.Loops or {}
        }

        for _, v53 in _ipairs(t22) do
            local v54 = table.find(v53, p33)

            if v54 then
                table.remove(v53, v54)
            end
        end

        p33:SetAttribute("Update15Sound", nil)
        p33.Looped = false

        if p33.SoundGroup == Cutscene and SFX and SFX:IsA("SoundGroup") then
            p33.SoundGroup = SFX
        end

        Fx.Tween(p33, p34, {
            Volume = 0
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut).Completed:Once(function() -- line: 521
            -- upvalues: p33 (copy)
            p33:Destroy()
        end)
    end

    function t6.PlayMusic(p35, p36, p37, p38) -- line: 525
        -- upvalues: p1 (copy), v41 (ref), Cutscene (copy), n3 (ref), v51 (ref), n4 (ref)
        if v51 then
            p1:FadeSound(v51, 0, math.max(0.25, p38 or 0), true)
        end

        v51 = nil
        n4 = p36

        if v41 then
            return
        end

        v51 = p1:Loop(p35, if p38 then 0 elseif n3 > 0 then p36 * 0.4 else p36, 1, p37)

        if v51 then
            v51:SetAttribute("Update15Sound", true)

            if Cutscene and Cutscene:IsA("SoundGroup") then
                v51.SoundGroup = Cutscene
            end

            if p38 then
                p1:FadeSound(v51, if n3 > 0 then p36 * 0.4 else p36, p38)
            end
        end
    end

    function t6.MusicTo(p39, p40) -- line: 545
        -- upvalues: p1 (copy), n3 (ref), v51 (ref), n4 (ref)
        n4 = p39

        if not v51 then
            return
        end

        p1:FadeSound(v51, if n3 > 0 then p39 * 0.4 else p39, p40)
    end

    function t6.MusicStop() -- line: 551
        -- upvalues: v51 (ref)
        if v51 then
            v51:Stop()
        end

        v51 = nil
    end

    function t6.MusicTail(p41) -- line: 557
        -- upvalues: v51 (ref), ringOut (copy)
        if v51 then
            ringOut(v51, p41)
        end

        v51 = nil
    end

    local Frame

    local function dropCaption(p42, p43) -- line: 567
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

        task.delay(p43 + 0.05, function() -- line: 578
            -- upvalues: p42 (copy)
            p42:Destroy()
        end)
    end

    local function showCaption(p44, p45, p46, p47) -- line: 582
        -- upvalues: p1 (copy), v41 (ref), Frame (ref), dropCaption (copy), Fx (copy)
        if not p1.Gui or v41 then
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

        local v63 = utf8.len(p46) or #p46
        local v67 = math.max(0.2, (math.min(p47 * 0.75, v63 * 0.045)))
        local NumberValue = Instance.new("NumberValue")

        NumberValue.Parent = TextLabel2
        NumberValue.Changed:Connect(function(p48) -- line: 648
            -- upvalues: TextLabel2 (copy)
            TextLabel2.MaxVisibleGraphemes = math.floor(p48 + 0.5)
        end)
        task.delay(0.08, function() -- line: 651
            -- upvalues: TextLabel2 (copy), v63 (copy), v67 (copy), NumberValue (copy), Fx (copy)
            if TextLabel2.Parent then
                Fx.Tween(NumberValue, v67, {
                    Value = v63
                }, Enum.EasingStyle.Linear)
            end
        end)
        task.delay(math.max(p47 + 1.2, 1 + v63 * 0.055, 2.2), function() -- line: 656
            -- upvalues: Frame2 (copy), dropCaption (copy)
            if Frame2.Parent then
                dropCaption(Frame2, 0.35)
            end
        end)
    end

    function t6.DropCaption(p49) -- line: 662
        -- upvalues: Frame (ref), dropCaption (copy)
        if Frame then
            dropCaption(Frame, p49 or 0.2)
        end
    end

    t6.Caption = showCaption

    function t6.Rumble(p50) -- line: 669
        -- upvalues: p1 (copy), v41 (ref)
        if not v41 then
            local function v71() -- line: 673
                -- upvalues: p50 (copy), p1 (copy)
                local HapticEffect = Instance.new("HapticEffect")

                HapticEffect.Type = p50
                HapticEffect.Parent = p1.Folder
                HapticEffect:Play()
                task.delay(2, function() -- line: 678
                    -- upvalues: HapticEffect (copy)
                    HapticEffect:Destroy()
                end)
            end

            pcall(v71)
        end
    end

    function t6.Say(p51, p52) -- line: 683
        -- upvalues: p1 (copy), t6 (copy), v41 (ref), n3 (ref), t18 (ref), t19 (copy), t20 (copy), v51 (ref), n4 (ref), showCaption (copy), t3 (copy), t4 (copy), t5 (copy)
        local v72 = t6.Sfx(p51, (p52 or 1) * 1.35)
        local v73 = t3[p51]

        if not (v72 and v73) then
            return v72
        end

        local v74 = t5[p51]

        if v74 then
            local v75 = t4[v74[1]]

            showCaption(v75.Name, v75.Color, v74[2], (v73.End - v73.Start) / v72.PlaybackSpeed)
        end

        n3 += 1

        if v51 then
            p1:FadeSound(v51, n4 * 0.4, 0.12)
        end

        local t23 = {}

        for _, v77 in ipairs(t18) do
            if v77.Parent and v77.IsPlaying then
                table.insert(t23, v77)

                if n3 == 1 then
                    p1:FadeSound(v77, v77.Volume * 0.55, 0.12)
                end
            end
        end

        t18 = t23

        if n3 == 1 then
            for v78, v79 in pairs(t19) do
                p1:FadeSound(v79, (t20[v78] or v79.Volume) * 0.55, 0.12)
            end
        end

        task.delay(v73.End / v72.PlaybackSpeed, function() -- line: 713
            -- upvalues: p1 (copy), v41 (ref), n3 (ref), t19 (copy), t20 (copy), v51 (ref), n4 (ref)
            n3 -= 1

            if n3 == 0 and not v41 then
                if v51 then
                    p1:FadeSound(v51, n4, 0.4)
                end

                for v82, v83 in pairs(t19) do
                    if t20[v82] then
                        p1:FadeSound(v83, t20[v82], 0.4)
                    end
                end
            end
        end)

        return v72
    end

    function t6.Line(p53, p54, p55) -- line: 728
        -- upvalues: t6 (copy), t3 (copy)
        local v84 = t3[p54]

        t6.At(p53 - (if v84 then v84.Start else 0), function() -- line: 730
            -- upvalues: p54 (copy), p55 (copy), t6 (copy)
            t6.Say(p54, p55)
        end)
    end

    function t6.Bed(p56, p57, p58) -- line: 734
        -- upvalues: p1 (copy), t6 (copy), v41 (ref), t19 (copy), t20 (copy)
        if v41 then
            return nil
        end

        if t19[p56] then
            t6.Unbed(p56, 0.1)
        end

        local v86 = p1:Loop(p56, if p58 then 0 else p57)

        if v86 then
            v86:SetAttribute("Update15Sound", true)

            if p58 then
                p1:FadeSound(v86, p57, p58)
            end
        end

        t19[p56] = v86
        t20[p56] = p57

        return v86
    end

    function t6.Unbed(p59, p60) -- line: 752
        -- upvalues: p1 (copy), t19 (copy), t20 (copy)
        local v87 = t19[p59]

        t19[p59] = nil
        t20[p59] = nil

        if v87 then
            p1:FadeSound(v87, 0, p60, true)
        end
    end

    function t6.Beds() -- line: 760
        -- upvalues: t19 (copy)
        return t19
    end

    function t6.Tail(p61, p62) -- line: 763
        -- upvalues: t19 (copy), t20 (copy), ringOut (copy)
        local v88 = t19[p61]

        t19[p61] = nil
        t20[p61] = nil

        if v88 then
            ringOut(v88, p62)
        end
    end

    function t6.Title(p63, p64, p65) -- line: 771
        -- upvalues: p1 (copy), t6 (copy), t7 (copy)
        if t6.DropCaption then
            t6.DropCaption(0.2)
        end

        t6.Sfx("Swoosh", 0.55, 0.9)
        t6.Sfx("U9TitleHit", 0.6, 1)

        local v89 = p1:Title(p63, p64, p65, {
            Slam = true
        })
        local v90

        for _, v91 in ipairs(p1.Gui and p1.Gui:GetChildren() or {}) do
            if v91.Name == "Title" and v91:IsA("Frame") then
                v90 = v91
            end
        end

        if v90 then
            v90.Position = UDim2.fromScale(0.5, 0.93)

            for _, descendant in ipairs(v90:GetDescendants()) do
                if descendant:IsA("UIStroke") then
                    descendant.Thickness = 0.1
                    descendant.LineJoinMode = Enum.LineJoinMode.Miter
                end
            end
        end

        local T = t7.T

        return function(p66) -- line: 794
            -- upvalues: v89 (copy), T (copy), t7 (copy)
            local v92 = 2 - (t7.T - T)

            if v92 > 0 then
                task.delay(v92, function() -- line: 797
                    -- upvalues: p66 (copy), v89 (copy)
                    if v89 then
                        v89(p66)
                    end
                end)
            elseif v89 then
                v89(p66)
            end
        end
    end

    function t6.TimeCard(p67, p68, p69) -- line: 807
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

            local v93 = t7.T + p68
            local v94

            v94 = t6.Every(function(p70) -- line: 834
                -- upvalues: p69 (copy), TextLabel (copy), UIStroke (copy), v93 (copy), v94 (ref), Kit (copy)
                local v95 = Kit.smooth((p70 - v93) / 0.4)
                local v96 = Kit.smooth((p70 - v93 - p69) / 0.35)

                TextLabel.TextTransparency = 1 - v95 * (1 - v96)
                UIStroke.Transparency = TextLabel.TextTransparency

                if v96 >= 1 then
                    v94()
                    TextLabel:Destroy()
                end
            end)
        end
    end

    local GradeFx = p1.GradeFx
    local v97, v98

    v98 = if GradeFx then GradeFx.Brightness else 0

    function t6.Grade(p71, p72) -- line: 848
        -- upvalues: GradeFx (copy), v97 (ref), v98 (ref), Fx (copy)
        if v97 then
            v97:Cancel()
        end

        v98 = p71.Brightness or v98

        if GradeFx then
            v97 = Fx.Tween(GradeFx, p72, p71)
        end
    end

    function t6.Punch(p73, p74, p75) -- line: 857
        -- upvalues: t13 (copy), GradeFx (copy), v97 (ref), v98 (ref), Fx (copy)
        p75 = p75 or 0.6

        if p74 > 0 then
            table.insert(t13, {
                Start = os.clock(),
                Size = p74,
                Time = math.max(p75, 0.01)
            })
        end

        local v100 = v97 and v97.PlaybackState == Enum.PlaybackState.Playing

        if GradeFx and p73 ~= 0 and not v100 then
            GradeFx.Brightness = v98 + p73
            Fx.Tween(GradeFx, p75, {
                Brightness = v98
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end
    end

    function t6.Park(p76) -- line: 868
        -- upvalues: v9 (ref)
        if p76 and p76:IsA("Model") then
            p76:PivotTo(v9.Park)
        end
    end

    p1:HoldDaylight()
    p1:HoldWeather()

    local t25 = {}
    local v102 = setmetatable(t25, {
        __mode = "k"
    })
    local t26 = {}
    local v103 = false

    local function ours(p77) -- line: 880
        -- upvalues: p1 (copy), v9 (ref)
        return p77:IsDescendantOf(v9.Folder) or p77:IsDescendantOf(p1.Folder)
    end

    local function hideGui(p78) -- line: 883
        -- upvalues: p1 (copy), v9 (ref), v102 (copy), t26 (copy), v103 (ref)
        if not (p78:IsA("BillboardGui") or p78:IsA("SurfaceGui")) or v102[p78] ~= nil or not p78.Enabled or p78:IsDescendantOf(v9.Folder) or p78:IsDescendantOf(p1.Folder) then
            return
        end

        v102[p78] = true
        v103 = true
        p78.Enabled = false
        v103 = false
        table.insert(t26, p78:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 891
            -- upvalues: p78 (copy), v102 (copy), v103 (ref)
            if v103 then
                return
            end

            v102[p78] = p78.Enabled

            if p78.Enabled then
                v103 = true
                p78.Enabled = false
                v103 = false
            end
        end))
    end

    for _, v105 in ipairs({
            workspace,
            LocalPlayer:FindFirstChildOfClass("PlayerGui")
        }) do
        for _, descendant in ipairs(v105:GetDescendants()) do
            hideGui(descendant)
        end

        table.insert(t26, v105.DescendantAdded:Connect(hideGui))
    end

    p1:Track(function() -- line: 909
        -- upvalues: v102 (copy), t26 (copy)
        for _, v106 in ipairs(t26) do
            v106:Disconnect()
        end

        for v107, v108 in pairs(v102) do
            if v107.Parent then
                v107.Enabled = v108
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

    local function liveHidden(p79) -- line: 925
        -- upvalues: t27 (copy)
        if t27[p79] == true or string.sub(p79, 1, 12) == "BossEventFX_" then
            return true
        end

        return string.sub(p79, -12) == "Model_Client"
    end

    local t28 = {}

    local function hidePart(p80) -- line: 930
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

    local function hide(p81) -- line: 942
        -- upvalues: hidePart (copy)
        hidePart(p81)

        for _, descendant in ipairs(p81:GetDescendants()) do
            hidePart(descendant)
        end
    end

    local function check(p82) -- line: 948
        -- upvalues: p1 (copy), t27 (copy), hidePart (copy), hide (copy)
        local Name = p82.Name

        if t27[Name] ~= true and string.sub(Name, 1, 12) ~= "BossEventFX_" and string.sub(Name, -12) ~= "Model_Client" then
            return
        end

        hidePart(p82)

        for _, descendant in ipairs(p82:GetDescendants()) do
            hidePart(descendant)
        end

        p1:Track(p82.DescendantAdded:Connect(function(p83) -- line: 951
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
    local result2 = v9 and v9.Folder
    local result = {
        ok,
        result2
    }

    for _, v109 in _ipairs(result) do
        local v110 = v109 and v109:FindFirstChild("LimitedRodDisplay", true)

        if v110 then
            hidePart(v110)

            for _, descendant in ipairs(v110:GetDescendants()) do
                hidePart(descendant)
            end
        end

        v110 = v109 and v109:FindFirstChild("NPC_Fathom", true)

        if v110 then
            hidePart(v110)

            for _, descendant in ipairs(v110:GetDescendants()) do
                hidePart(descendant)
            end
        end
    end

    p1:Track(function() -- line: 972
        -- upvalues: t28 (copy)
        for v111, v112 in pairs(t28) do
            if v111.Parent and v111[v112.Property] == v112.Set then
                v111[v112.Property] = v112.Old
            end
        end
    end)
    t6.Cast = {}

    for v113, v114 in pairs(v9.Cast) do
        result = Actors.Cast(t6, v113, v114)

        if result then
            t6.Cast[v113] = result
        end
    end

    for v115, v116 in pairs(t6.Cast) do
        if v115 ~= "Captain" then
            for _, v117 in pairs(Poses) do
                if type(v117) == "table" and v117.Reach then
                    v116:Resolve(v117)
                end
            end
        end
    end

    function t6.Hero() -- line: 997
        -- upvalues: t6 (copy), Actors (copy)
        if not t6.HeroRig then
            t6.HeroRig = Actors.Hero(t6)
        end

        return t6.HeroRig
    end

    for _, v118 in ipairs(t1) do
        result = v118[1]

        local v119 = script:FindFirstChild(result)

        if v119 then
            result2 = function() -- line: 1007
                -- upvalues: t6 (copy), v119 (copy)
                require(v119)(t6)
            end

            ok, result2 = pcall(result2)

            if not ok then
                warn(string.format("[Cutscene] Update15 section %s: %s", result, (tostring(result2))))
            end
        end
    end

    if p2.FreezeAt then
        t6.At(p2.FreezeAt, function() -- line: 1017
            -- upvalues: p1 (copy), v11 (ref)
            v11 = true
            p1:SetTimeScale(0)
        end)
    end

    local n5 = 1

    if p2.FreezeList then
        for _, v120 in ipairs(p2.FreezeList) do
            t6.At(v120, function() -- line: 1025
                -- upvalues: v5 (ref), p1 (copy), v11 (ref), n5 (ref), v120 (copy)
                n5 = p1.TimeScale
                v11 = true
                p1:SetTimeScale(0)
                v5.Frozen = v120
            end)
        end
    end

    local v101 = v5.Continue or 0

    table.sort(t8, function(p84, p85) -- line: 1034
        if p84.At == p85.At then
            return p84.Order < p85.Order
        end

        return p84.At < p85.At
    end)

    local n6 = 1

    if v5.From and v5.From > 0 then
        local n7 = 1

        while t8[n7] and t8[n7].At < v5.From do
            World = t8[n7]
            n7 += 1
            n6 = n7

            if World.Setup or World.At == 0 then
                result = World.Fn
                _ipairs, result = pcall(result)

                if not _ipairs then
                    warn(string.format("[Cutscene] Update15 setup cue %.2f: %s", World.At, (tostring(result))))
                end
            end
        end

        t7.T = v5.From
        t7.S = v5.From
        p1:SetTimeScale(1)
        p1:Fade(1, 0.1)
    end

    p1:OnStep(function(p86, p87) -- line: 1057
        -- upvalues: t7 (copy), v11 (ref), t8 (copy), t9 (copy), v41 (ref), n6 (ref)
        if v41 then
            return
        end

        if not v11 then
            t7.T += p86
            t7.S += p87
        end

        while t8[n6] and t8[n6].At <= t7.T do
            local v122 = t8[n6]

            n6 += 1

            local Fn = v122.Fn
            local ok, result = pcall(Fn)

            if not ok then
                warn(string.format("[Cutscene] Update15 cue %.2f: %s", v122.At, (tostring(result))))
            end
        end

        local v123 = if v11 then 0 else p87

        for _, v124 in ipairs(table.clone(t9)) do
            if table.find(t9, v124) then
                local T, S = t7.T, t7.S
                local ok, result = pcall(v124, T, S, v123)

                if not ok then
                    local v125 = table.find(t9, v124)

                    if v125 then
                        table.remove(t9, v125)
                    end

                    warn(string.format("[Cutscene] Update15 updater at %.2f: %s", t7.T, (tostring(result))))
                end
            end
        end
    end)
    World = t2.End + 0.8

    while true do
        if not (t7.T < World) or v41 then
            local v128 = v11

            if not v128 then
                break
            end
        end

        task.wait()

        if v5.FreezeList then
            if v11 and v101 < (v5.Continue or 0) then
                v101 = v5.Continue
                v11 = false
                v5.Frozen = nil
                p1:SetTimeScale(n5)
            end
        elseif v11 and t7.T >= v5.FreezeAt then
            _ipairs = os.clock() + (v5.FreezeHold or 30)

            while os.clock() < _ipairs and (not v5.Release or not v5.Release()) do
                task.wait(0.1)
            end

            break
        end
    end

    if v41 then
        task.wait(0.39999999999999997)
    end

    finishSkip(v41)
    p1:Shot(function() -- line: 1112
        -- upvalues: _CFrame (copy), v2 (copy)
        return _CFrame * v2
    end)
    task.wait()
    p1:GlideBack(1.2)
end
