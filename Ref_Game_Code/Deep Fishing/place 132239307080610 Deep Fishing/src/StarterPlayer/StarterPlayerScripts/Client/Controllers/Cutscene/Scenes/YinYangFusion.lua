-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Smoothstep = require(ReplicatedStorage.Shared.Modules.Math.Smoothstep)
local Puppet = require(script.Parent.Parent:WaitForChild("Puppet"))
local t1 = {
    ColorCorrection = {
        Saturation = -0.04,
        Brightness = 0.02,
        Contrast = 0.12,
        TintColor = Color3.fromRGB(240, 240, 250)
    },
    Bloom = {
        Intensity = 0.5,
        Size = 26,
        Threshold = 1.25
    }
}
local t2 = {
    Waist = { 12, 0, 0 },
    Neck = { 10, 0, 0 }
}
local t3 = {
    Waist = { 0, 0, 0 },
    Neck = { 0, 0, 0 }
}

local function flat(p1) -- line: 110
    local v1 = Vector3.new(p1.X, 0, p1.Z)

    if v1.Magnitude > 0.001 then
        return v1.Unit
    end

    return (Vector3.new(0, 0, 1))
end

local function backOut(p2) -- line: 115
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p2, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

local function newSkipButton(p3) -- line: 119
    -- upvalues: UserInputService (copy)
    local v2 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
    local TextButton = Instance.new("TextButton")

    TextButton.Name = "Skip"
    TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
    TextButton.Position = UDim2.fromScale(0.915, 0.05)
    TextButton.Size = UDim2.fromScale(0.3, 0.05)
    TextButton.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
    TextButton.BackgroundTransparency = 0.45
    TextButton.AutoButtonColor = false
    TextButton.Font = Enum.Font.FredokaOne
    TextButton.TextScaled = true
    TextButton.Text = v2 and "Tap to Skip" or "Click to Skip"
    TextButton.TextColor3 = Color3.new(1, 1, 1)
    TextButton.TextTransparency = 0.1
    TextButton.Modal = true
    TextButton.Visible = false
    TextButton.ZIndex = 20

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

    UIAspectRatioConstraint.AspectRatio = 3.6
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
    UIAspectRatioConstraint.Parent = TextButton

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(0.5, 0)
    UICorner.Parent = TextButton

    local UIPadding = Instance.new("UIPadding")

    UIPadding.PaddingTop = UDim.new(0.2, 0)
    UIPadding.PaddingBottom = UDim.new(0.2, 0)
    UIPadding.PaddingLeft = UDim.new(0.1, 0)
    UIPadding.PaddingRight = UDim.new(0.1, 0)
    UIPadding.Parent = TextButton

    local UIStroke = Instance.new("UIStroke")

    UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
    UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    UIStroke.Thickness = 0.04
    UIStroke.Color = Color3.new(1, 1, 1)
    UIStroke.Transparency = 0.7
    UIStroke.Parent = TextButton
    TextButton.Parent = p3

    return TextButton
end

return function(p4, p5) -- line: 161
    -- upvalues: Lighting (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), UserInputService (copy), Smoothstep (copy), Puppet (copy), t1 (copy), t2 (copy), t3 (copy), newSkipButton (copy)
    local Character = p4.Player.Character

    if not Character then
        error("yinyang_fusion_no_character")
    end

    p4:Fade(0, 0.3, Color3.new(0, 0, 0))
    task.wait(0.3)
    p4.FadeFrame.BackgroundTransparency = 0
    p4:Letterbox(true, 0.01)

    local Times, Centre, Disc, Turn = p5.Times, p5.Centre, p5.Disc, p5.Turn
    local YinEye, YangEye, Payload = p5.YinEye, p5.YangEye, p5.Payload
    local v3 = RaycastParams.new()

    v3.FilterType = Enum.RaycastFilterType.Exclude

    local t4 = {
        p4.Folder
    }

    for _, player in ipairs(Players:GetPlayers()) do
        if player.Character then
            table.insert(t4, player.Character)
        end
    end

    v3.FilterDescendantsInstances = t4

    local function floorAt(p6) -- line: 188
        -- upvalues: v3 (copy)
        local v4 = workspace:Raycast(p6 + Vector3.new(0, 4, 0), Vector3.new(-0, -30, -0, -0), v3)

        if v4 then
            return v4.Position
        end

        return p6
    end

    local Stand = p5.Stand
    local v5 = workspace:Raycast(Stand + Vector3.new(0, 4, 0), Vector3.new(-0, -30, -0, -0), v3)

    if v5 then
        Stand = v5.Position
    end

    local v6 = Centre - Stand
    local v7 = Vector3.new(v6.X, 0, v6.Z)
    local v8 = if v7.Magnitude > 0.001 then v7.Unit else Vector3.new(0, 0, 1)
    local v9 = p4:CloneRig(CFrame.lookAt(Stand, Stand + v8))

    if not v9 then
        error("yinyang_fusion_no_rig")
    end

    local RodBack = v9.Model:FindFirstChild("RodBack")

    if RodBack then
        RodBack:Destroy()
    end

    if v9.IsR15 then
        v9.Puppet = Puppet.new(v9.Model, {
            Mode = "Layer",
            Speed = function() -- Speed | line: 206
                -- upvalues: p4 (copy)
                return p4.TimeScale
            end
        })
        p4:Track(function() -- line: 210
            -- upvalues: v9 (copy)
            v9.Puppet:Destroy()
        end)
    end

    p4:HideOthers()
    p4:HideViews({
        "PlayerPets",
        "PetFishing",
        Character.Name
    })
    p4:HoldDaylight()
    p4:HoldWeather()

    local v10 = Stand - v8 * 11 + Vector3.new(0, 5.5, 0)

    local function lookAt(p7) -- line: 221
        -- upvalues: v9 (copy)
        if v9.Puppet then
            v9.Puppet:LookAt(p7)
        end
    end

    local function hold(p8, p9, p10) -- line: 226
        -- upvalues: v9 (copy)
        if v9.Puppet then
            v9.Puppet:Hold(p8, p10 or 1, p9)
        end
    end

    local function cut(p11) -- line: 231
        -- upvalues: p4 (copy)
        p4:Shot(p11)
        p4:Punch(0, 8, 0.25)
    end

    local function gradeTo(p12, p13) -- line: 235
        -- upvalues: p4 (copy), TweenService (copy)
        if p4.GradeFx then
            TweenService:Create(p4.GradeFx, TweenInfo.new(p13, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), p12):Play()
        end
    end

    local CurrentCamera = workspace.CurrentCamera
    local v11 = p5.MakeShow({
        Parent = p4.Folder.Parent,
        AddEmitter = function(p14) -- AddEmitter | line: 244
            -- upvalues: p4 (copy)
            table.insert(p4.Emitters, p14)
        end,
        Sound = function(p15, p16, p17) -- Sound | line: 247
            -- upvalues: p4 (copy)
            p4:Sound(p15, p16, p17)
        end,
        FacePoint = function() -- FacePoint | line: 250
            -- upvalues: CurrentCamera (copy)
            return CurrentCamera.CFrame.Position
        end,
        DiveTarget = function() -- DiveTarget | line: 253
            -- upvalues: v9 (copy)
            return v9.Root.Position + Vector3.new(0, 1.2, 0)
        end
    })

    if not v11 then
        error("yinyang_fusion_no_show")
    end

    p4:OnStep(function(p18, p19) -- line: 260
        -- upvalues: p5 (copy)
        if p18 > 0 then
            p5.SetRate(p19 / p18)
        end
    end)

    local function untilShow(p20) -- line: 266
        -- upvalues: v11 (copy)
        while not v11.Finished and v11.Clock < p20 do
            task.wait()
        end
    end

    local v12 = p4:Loop("PortalHum", 0.2, 1)
    local v13 = false
    local v14 = false
    local v15, v16, Sky, clone

    local function restoreSky() -- line: 280
        -- upvalues: Sky (ref), clone (ref), Lighting (copy)
        if clone then
            clone:Destroy()
            clone = nil
        end

        if not Sky then
            return
        end

        Sky.Parent = Lighting
        Sky = nil
    end

    p4:Track(restoreSky)

    local function splitSky() -- line: 292
        -- upvalues: Turn (copy), Sky (ref), clone (ref), Lighting (copy), ReplicatedStorage (copy)
        local Sky2 = ReplicatedStorage.Prefabs.World.MutationEvents.YinYang:FindFirstChild("Sky")

        if not Sky2 then
            return
        end

        local Sky3 = Lighting:FindFirstChildOfClass("Sky")

        if Sky3 then
            Sky = Sky3
            Sky3.Parent = nil
        end

        clone = Sky2:Clone()

        local _, v17 = Turn:ToOrientation()
        local clone2 = clone

        clone2.SkyboxOrientation = Vector3.new(0, math.deg(v17) + 14, 0)
        clone.Parent = Lighting
    end

    local v19 = p4:Track((newSkipButton(p4.Gui)))

    local function skip() -- line: 309
        -- upvalues: p4 (copy), v13 (ref), v14 (ref), v15 (ref), v19 (copy)
        if v13 or not v14 then
            return
        end

        v13 = true
        p4.Skipped = true
        v19.Visible = false

        if v15 then
            task.cancel(v15)
        end
    end

    p4:Track(v19.Activated:Connect(skip))
    p4:Track(UserInputService.InputBegan:Connect(function(p21, p22) -- line: 321
        -- upvalues: p4 (copy), v13 (ref), v14 (ref), v15 (ref), v19 (copy)
        if p22 or p21.KeyCode ~= Enum.KeyCode.ButtonB and p21.KeyCode ~= Enum.KeyCode.Backspace or v13 or not v14 then
            return
        end

        v13 = true
        p4.Skipped = true
        v19.Visible = false

        if v15 then
            task.cancel(v15)
        end
    end))

    local function eyeShot(p23, p24) -- line: 327
        -- upvalues: Centre (copy), Smoothstep (copy)
        local v20 = Centre - p23
        local v21 = Vector3.new(v20.X, 0, v20.Z)
        local v22 = if v21.Magnitude > 0.001 then v21.Unit else Vector3.new(0, 0, 1)
        local v24 = Vector3.new(-v22.Z, 0, v22.X) * p24
        local v25 = p23 + v22 * 14 + v24 * 8 + Vector3.new(0, 3, 0)
        local v26 = p23 + Vector3.new(0, 5, 0)

        return function(p25) -- line: 332
            -- upvalues: v25 (copy), v26 (copy), Smoothstep (copy)
            return CFrame.lookAt(v25:Lerp(v26, 0.1 * Smoothstep(p25 / 1.7)), v26), 48
        end
    end

    local function endShot() -- line: 337
        -- upvalues: Stand (ref), v8 (copy), v10 (copy)
        return CFrame.lookAt(v10, Stand + v8 * 6 + Vector3.new(0, 6, 0)), 62
    end

    local function run() -- line: 341
        -- upvalues: p4 (copy), Times (copy), Centre (copy), Disc (copy), Turn (copy), YinEye (copy), YangEye (copy), Payload (copy), Stand (ref), v8 (copy), v9 (copy), untilShow (copy), v12 (copy), v14 (ref), v16 (ref), Sky (ref), clone (ref), splitSky (copy), v19 (copy), endShot (copy), Lighting (copy), ReplicatedStorage (copy), TweenService (copy), Smoothstep (copy), t1 (copy), t2 (copy), t3 (copy)
        local Position = v9.Head and v9.Head.Position or Stand + Vector3.new(0, 5, 0)
        local v29 = Stand - v8 * 13 + Vector3.new(-v8.Z, 0, v8.X) * 4 + Vector3.new(0, 2.6, 0)
        local v30 = Disc - Vector3.new(0, 11, 0)

        p4:Shot(function(p26) -- line: 345
            -- upvalues: v29 (copy), v30 (copy), Times (copy), Smoothstep (copy)
            return CFrame.lookAt(v29:Lerp(v30, 0.05 * Smoothstep(p26 / Times.Yin)), v30), 66
        end)
        p4:Fade(1, 0.25)
        p4:Sound("YinYangTurn", 1, 0.7)
        p4:Sound("KrakenRumble", 0.8, 0.35)
        p4:Sound("U9Shimmer", 0.8, 0.35)

        if v9.Puppet then
            v9.Puppet:LookAt(Disc)
        end

        v14 = true
        v19.Visible = true
        untilShow(Times.Yin)

        local v28 = Centre - YinEye
        local v31 = Vector3.new(v28.X, 0, v28.Z)
        local v32 = if v31.Magnitude > 0.001 then v31.Unit else Vector3.new(0, 0, 1)

        v28 = Vector3.new(-v32.Z, 0, v32.X) * 1

        local v33 = YinEye + v32 * 14 + v28 * 8 + Vector3.new(0, 3, 0)
        local v34 = YinEye + Vector3.new(0, 5, 0)

        p4:Shot(function(p27) -- line: 332
            -- upvalues: v33 (copy), v34 (copy), Smoothstep (copy)
            return CFrame.lookAt(v33:Lerp(v34, 0.1 * Smoothstep(p27 / 1.7)), v34), 48
        end)
        p4:Punch(0, 8, 0.25)
        p4:Sound("U11GenCometWhooshA", 1, 0.45)

        local v27 = YinEye + Vector3.new(0, 4, 0)

        if v9.Puppet then
            v9.Puppet:LookAt(v27)
        end

        task.wait(0.1)
        p4:Sound("YinYangKoi", 1, 0.8)
        p4:Sound("U9GenJumpSplash", 0.9, 0.6)
        untilShow(Times.Yang)

        local _CFrame = workspace.CurrentCamera.CFrame

        v31 = Centre - YangEye

        local X = Vector3.new(v31.X, 0, v31.Z)

        v28 = if X.Magnitude > 0.001 then X.Unit else Vector3.new(0, 0, 1)

        local X3 = -v28.Z
        local X4 = v28.X

        v31 = Vector3.new(X3, 0, X4) * -1

        local v35 = YangEye + v28 * 14 + v31 * 8 + Vector3.new(0, 3, 0)
        local v36 = YangEye + Vector3.new(0, 5, 0)

        local function v37(p28) -- line: 332
            -- upvalues: v35 (copy), v36 (copy), Smoothstep (copy)
            return CFrame.lookAt(v35:Lerp(v36, 0.1 * Smoothstep(p28 / 1.7)), v36), 48
        end

        p4:Shot(function(p29) -- line: 367
            -- upvalues: _CFrame (copy), v37 (copy), Smoothstep (copy)
            local v38, v39 = v37(p29)

            if p29 < 0.22 then
                return _CFrame:Lerp(v38, Smoothstep(p29 / 0.22)), v39
            end

            return v38, v39
        end)
        p4:Sound("U11GenCometWhooshB", 1.1, 0.5)
        v32 = YangEye + Vector3.new(0, 4, 0)

        if v9.Puppet then
            v9.Puppet:LookAt(v32)
        end

        task.wait(0.1)
        p4:Sound("YinYangKoi", 1.15, 0.7)
        p4:Sound("YinYangChime", 1, 0.6)
        untilShow(Times.Fly)
        p4:Shot(function(p30) -- line: 381
            -- upvalues: Times (copy), Centre (copy), Turn (copy), Smoothstep (copy)
            local v40 = Smoothstep(p30 / (Times.Dance - Times.Fly))

            return CFrame.lookAt(Centre + Turn:VectorToWorldSpace((Vector3.new(15, 112, 26)):Lerp(Vector3.new(11, 94, 19), v40)), Centre + Vector3.new(0, 0, 0)), 50
        end)
        p4:Punch(0, 8, 0.25)
        p4:Sound("TravelRiser", 0.8, 0.45)
        p4:Sound("U11GenCometWhooshB", 0.8, 0.5)
        p4:Sound("YinYangTide", 0.8, 0.45)
        p4:FadeSound(v12, 0.32000000000000006, Times.Dance - Times.Fly)
        v32 = Centre + Vector3.new(0, 6, 0)

        if v9.Puppet then
            v9.Puppet:LookAt(v32)
        end

        untilShow(Times.Dance)
        p4:Shot(function(p31) -- line: 393
            -- upvalues: Centre (copy), Turn (copy), Smoothstep (copy)
            local v42 = math.rad(-36 + 58 * Smoothstep(p31 / 1.3))
            local v45 = Centre + Turn:VectorToWorldSpace((Vector3.new(math.cos(v42), 0, (math.sin(v42))))) * 21 + Vector3.new(0, 5, 0)

            return CFrame.lookAt(v45, Centre + Vector3.new(0, 12, 0)), 56
        end)
        p4:Punch(0, 8, 0.25)
        p4:Sound("U11GenCometWhooshA", 1.1, 0.5)
        v32 = Disc - Vector3.new(0, 6, 0)

        if v9.Puppet then
            v9.Puppet:LookAt(v32)
        end

        untilShow(Times.Dance + 0.57)
        p4:Sound("YinYangSuck", 1, 0.95)
        untilShow(Times.Dance + 1.3)
        v32 = Vector3.new(-v8.Z, 0, v8.X)

        local v46 = (v9.Head and v9.Head.Position or Position) - v8 * 10 + Vector3.new(0, 0.6, 0) + v32 * 3.6

        p4:Shot(function() -- line: 407
            -- upvalues: v46 (copy), Disc (copy)
            return CFrame.lookAt(v46, Disc - Vector3.new(0, 8, 0)), 68
        end)
        p4:Punch(0, 8, 0.25)

        if v9.Puppet then
            v9.Puppet:Hold(t2, 1, 0.5)
        end

        if v9.Puppet then
            v9.Puppet:LookAt(Disc)
        end

        p4:Sound("TravelRiser", 1.3, 0.4)
        p4:Sound("U11GenCometWhooshB", 1.25, 0.5)
        untilShow(Times.Dance + 2.2)

        local v47 = Centre + Turn:VectorToWorldSpace((Vector3.new(3, 1.5, 3)))

        p4:Shot(function(p32) -- line: 417
            -- upvalues: v47 (copy), Disc (copy), TweenService (copy)
            local Value = TweenService:GetValue(math.clamp(p32 / 0.3, 0, 1), Enum.EasingStyle.Back, Enum.EasingDirection.Out)

            return CFrame.lookAt(v47, Disc), Value * -12 + 46
        end)
        p4:Punch(0, 8, 0.25)
        p4:Sound("U11GenCometWhooshA", 1.4, 0.45)
        untilShow(Times.Breath)
        X = Turn:VectorToWorldSpace((Vector3.new(1, 0, -0.22)))

        local X2 = X.X
        local Z = X.Z

        X3 = Vector3.new(X2, 0, Z)

        local v49 = if X3.Magnitude > 0.001 then X3.Unit else Vector3.new(0, 0, 1)

        p4:Shot(function(p33) -- line: 425
            -- upvalues: v49 (copy), Disc (copy), Smoothstep (copy)
            local v50 = 12 + -2 * Smoothstep(p33 / 1)

            return CFrame.lookAt(Disc + v49 * v50 - Vector3.new(0, 1.6, 0), Disc), 32
        end)
        p4:Punch(0, 8, 0.25)
        p4:RampTimeScale(0.6, 0.2)
        p4:FadeSound(v12, 0.02, 0.2)
        X = {
            Saturation = -1
        }

        if p4.GradeFx then
            TweenService:Create(p4.GradeFx, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), X):Play()
        end

        untilShow(Times.Merge)

        local v51 = Turn:VectorToWorldSpace((Vector3.new(1, 0, 0)))

        p4:Shot(function(p34) -- line: 435
            -- upvalues: v51 (copy), Disc (copy), Smoothstep (copy)
            local v52 = -0.26 + 0.52 * Smoothstep(p34 / 3.6)
            local v55 = v51 * math.cos(v52) + Vector3.new(-v51.Z, 0, v51.X) * math.sin(v52)
            local v57 = math.max(1 - p34 / 0.45, 0)

            return CFrame.lookAt(Disc + v55 * 19 - Vector3.new(0, 5, 0), Disc), v57 * 12 * v57 + 56
        end)
        p4.FadeFrame.BackgroundColor3 = Color3.new(1, 1, 1)
        p4.FadeFrame.BackgroundTransparency = 0
        p4:Fade(1, 0.7, Color3.new(1, 1, 1))
        p4:Punch(0.25, 14, 0.5)
        splitSky()
        p4:Sky({
            ClockTime = 14,
            Brightness = 2
        })
        p4:Light(t1, 0)
        X3 = {
            Saturation = 0.3
        }

        if p4.GradeFx then
            TweenService:Create(p4.GradeFx, TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), X3):Play()
        end

        task.delay(0.2, function() -- line: 449
            -- upvalues: p4 (copy), TweenService (copy)
            local t7 = {
                Saturation = 0.05
            }

            if p4.GradeFx then
                TweenService:Create(p4.GradeFx, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), t7):Play()
            end
        end)
        p4:Sound("YinYang", 1, 1.1)
        p4:Sound("YinYangBoom", 1, 0.7)
        p4:Sound("YinYangTrail", 1, 0.55)
        p4:Sound("U11GenSlowBoom", 1, 0.5)
        p4:Sound("YinYangTide", 0.7, 0.5)

        if v9.Puppet then
            v9.Puppet:LookAt(Disc)
        end

        p4:SetTimeScale(0.32)
        p4:FadeSound(v12, 0.2, 2)
        p4:Wait(0.4)
        v16 = p4:Title("YinYang " .. Payload.Name, "x25", Color3.fromRGB(250, 246, 234), {
            Slam = true
        })
        X3 = p4.Gui:FindFirstChild("Title")

        local TextLabel = X3 and X3:FindFirstChildOfClass("TextLabel")

        if TextLabel then
            Z = function() -- line: 467
                -- upvalues: TextLabel (copy), ReplicatedStorage (copy)
                require(ReplicatedStorage.Shared.Utils.Text.Visuals).PaintMutation(TextLabel, "YinYang")
            end

            X4, Z = pcall(Z)

            if not X4 then
                warn(string.format("yinyang_fusion_title_paint_failed: %s", (tostring(Z))))
            end
        end

        p4:Sound("U10GenShinySting", 1, 0.6)
        p4:Sound("YinYangChime", 0.9, 0.5)
        p4:Wait(0.7000000000000001)
        p4:RampTimeScale(1, 0.8)
        p4:Wait(1.5)

        if v16 then
            v16(0.4)
            v16 = nil
        end

        untilShow(Times.Dive - 0.8)
        p4:SetTimeScale(1)
        X4 = v9.Head

        local Position2 = if X4 then v9.Head.Position else nil

        if X4 and Position2 then
            Position = Position2
        end

        local v58 = Position + v8 * 7.5 - Vector3.new(0, 0.8, 0)

        p4:Shot(function(p35) -- line: 488
            -- upvalues: Position (ref), v58 (copy), Smoothstep (copy)
            local v59 = 1 + -0.14 * Smoothstep(p35 / 1)

            return CFrame.lookAt(Position + (v58 - Position) * v59, Position + Vector3.new(0, 0.4, 0)), 38
        end)
        p4:Punch(0, 8, 0.25)
        p4:Sound("U9Shimmer", 1, 0.4)
        untilShow(Times.Dive)

        if v9.Puppet then
            v9.Puppet:Hold(t3, 0, 0.4)
        end

        p4:Shot(endShot)
        p4:Punch(0, 8, 0.25)
        X4 = Disc - Vector3.new(0, 8, 0)

        if v9.Puppet then
            v9.Puppet:LookAt(X4)
        end

        p4:FadeSound(v12, 0, Times.End - Times.Dive)
        untilShow(Times.End - 0.05)
        p4:Sound("Popping", 1, 0.8)
        p4:Sound("U9Shimmer", 0.7, 0.4)
        p4.FadeFrame.BackgroundColor3 = Color3.new(1, 1, 1)
        p4.FadeFrame.BackgroundTransparency = 0.1
        task.wait(0.1)

        if clone then
            clone:Destroy()
            clone = nil
        end

        if Sky then
            X4 = Sky
            X4.Parent = Lighting
            Sky = nil
        end

        p4:Sky(nil)
        p4:Light(nil, 0)
        X4 = Stand + v8 * 8 + Vector3.new(0, 4, 0)

        if v9.Puppet then
            v9.Puppet:LookAt(X4)
        end

        p4:Fade(1, 0.5, Color3.new(1, 1, 1))
    end

    local v60 = false
    local result

    v15 = task.spawn(function() -- line: 515
        -- upvalues: run (copy), v60 (ref), result (ref)
        local ok, result2 = pcall(run)

        if ok then
            result2 = nil
        end

        result = result2
        v60 = true
    end)

    while not v60 and not v13 do
        task.wait()
    end

    if result then
        v11:Finish()
        error(result, 0)
    end

    v14 = false
    v19.Visible = false

    if v13 then
        p4.FadeFrame.BackgroundColor3 = Color3.new(0, 0, 0)
        p4:Fade(0, 0.2)

        if v16 then
            v16(0.2)
        end

        p4:Wait(0.2)
        p4:SetTimeScale(1)
        v11:Finish()

        if clone then
            clone:Destroy()
            clone = nil
        end

        if Sky then
            Sky.Parent = Lighting
            Sky = nil
        end

        p4:Sky(nil)
        p4:Light(nil, 0)

        if p4.GradeFx then
            p4.GradeFx.Saturation = 0.05
        end

        p4:FadeSound(v12, 0, 0.1)

        if v9.Puppet then
            v9.Puppet:Hold(t3, 0, 0.1)
        end

        p4:Shot(endShot)
        p4:Fade(1, 0.3)
    end

    p5.SetRate(1)
    p4:PlaceCharacter(v9.Root.CFrame)
    p4:GlideBack(1.1)
end
