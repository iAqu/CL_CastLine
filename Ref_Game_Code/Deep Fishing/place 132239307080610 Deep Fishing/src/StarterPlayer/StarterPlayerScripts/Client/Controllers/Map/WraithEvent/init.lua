-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local WorldsConfig = require(ReplicatedStorage.Shared.Config.WorldsConfig)
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local Dialog = require(ReplicatedStorage.Shared.Modules.Interaction.Dialog)
local Rig = require(script:WaitForChild("Rig"))
local FX = require(script:WaitForChild("FX"))
local Show = require(script:WaitForChild("Show"))
local Encounter = require(script:WaitForChild("Encounter"))
local t1 = {
    View = false,
    Primed = false,
    Unseen = false,
    NotifiedFor = false,
    RetryAt = 0,
    GradeEffect = false,
    Tint = false,
    BedSound = false,
    BedTarget = 0,
    DroneSound = false,
    SceneImpact = false,
    BusyAt = 0,
    CatchAt = false,
    Bells = false,
    BellQuery = false,
    Kit = {
        Rig = Rig,
        FX = FX,
        Show = Show,
        Encounter = Encounter
    }
}
local _ = {
    Name = "WraithRise",
    Before = 0.8,
    TutorialDone = 100,
    Idle = 4
}
local _ = {
    Name = "WraithCatch",
    Wait = 25
}
local _ = {
    Depth = 190,
    Time = 4
}
local t2 = {
    Name = "WraithEventGrade",
    Saturation = -0.1,
    Contrast = 0.07,
    Brightness = -0.02,
    Out = 2.5,
    Tint = Color3.fromRGB(224, 220, 255)
}
local _ = {
    Near = 320,
    Far = 1400,
    Floor = 0.35
}
local t3 = {
    Name = "WraithChoir",
    Gain = 1,
    Speed = 0.92,
    In = 2,
    Out = 2.5
}
local t4 = {
    Name = "WraithChoir",
    Gain = 1.1,
    Speed = 0.62,
    In = 1.5,
    Out = 0.8
}
local t5 = {
    Title = "THE BELL TOLLS!",
    Sub = "x2 LUCK - CAST NOW",
    Blessed = "BLESSED CAST!",
    Icon = "rbxassetid://124357056155461",
    Aspect = 4.4,
    In = 0.35,
    FadeIn = 0.2,
    Out = 0.35,
    OutScale = 0.85,
    Outline = 0.1,
    BarOutline = 0.2,
    Font = Font.new("rbxasset://fonts/families/FredokaOne.json"),
    Position = UDim2.fromScale(0.5, 0.215),
    Size = UDim2.fromScale(0.24, 0.075),
    MinSize = Vector2.new(264, 60),
    TextInk = Color3.fromRGB(50, 50, 50),
    Violet = {
        Color3.fromRGB(238, 222, 255),
        Color3.fromRGB(164, 102, 255)
    },
    Gold = {
        Color3.fromRGB(252, 255, 73),
        Color3.fromRGB(255, 149, 0)
    },
    Fill = {
        Color3.fromRGB(120, 60, 230),
        Color3.fromRGB(200, 150, 255)
    },
    FillGold = {
        Color3.fromRGB(255, 149, 0),
        Color3.fromRGB(252, 230, 73)
    }
}

function t1.Entry(_) -- line: 80
    -- upvalues: BossEventConfig (copy)
    return BossEventConfig.Events.Wraithwhale
end

function t1.Prefab(p2) -- line: 84
    -- upvalues: PrefabFolder (copy)
    local v1 = p2:Entry()
    local v2 = v1 and PrefabFolder.Get("BossEvents", 5)
    local v3 = v2 and v2:FindFirstChild(v1.Prefab)

    return if v3 and v3:IsA("Model") then v3 else nil
end

function t1.Play(p3, p4, p5, p6, p7, p8) -- line: 91
    -- upvalues: SoundService (copy), Debris (copy), SFXFolder (copy)
    local CurrentCamera = workspace.CurrentCamera
    local View = p3.View

    if not CurrentCamera or View and not View.Presenting and (CurrentCamera.CFrame.Position - View.Post).Magnitude > 3200 then
        return nil
    end

    local v4 = SoundService:FindFirstChild(p4, true)

    if not (v4 and v4:IsA("Sound")) then
        return nil
    end

    local v5 = p5 or 1

    if p7 then
        v5 *= 1 - 0.65 * math.clamp(((CurrentCamera.CFrame.Position - p7).Magnitude - 320) / 1080, 0, 1)
    end

    local clone = v4:Clone()

    clone.Volume *= v5
    clone.PlaybackSpeed = p6 or 1
    clone.Looped = false
    clone.Parent = SFXFolder()
    clone:Play()
    clone.Ended:Once(function() -- line: 113
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    Debris:AddItem(clone, 30)

    if p8 then
        p3:Fade(clone, 0.8, p8)
    end

    return clone
end

function t1.Fade(_, p10, p11, p12) -- line: 123
    -- upvalues: TweenService (copy), Debris (copy)
    if p10 then
        local function go() -- line: 127
            -- upvalues: p10 (copy), p11 (copy), TweenService (copy), Debris (copy)
            if p10.Parent then
                TweenService:Create(p10, TweenInfo.new(p11), {
                    Volume = 0
                }):Play()
                Debris:AddItem(p10, p11 + 0.05)
            end
        end

        if p12 then
            task.delay(p12, go)
        else
            go()
        end
    end
end

local function loop(p13) -- line: 140
    -- upvalues: SoundService (copy), TweenService (copy), SFXFolder (copy)
    local v7 = SoundService:FindFirstChild(p13.Name, true)

    if not (v7 and v7:IsA("Sound")) then
        return nil, 0
    end

    local clone = v7:Clone()
    local v8 = clone.Volume * p13.Gain

    clone.Looped = true
    clone.PlaybackSpeed = p13.Speed
    clone.Volume = 0
    clone.Parent = SFXFolder()
    clone:Play()
    TweenService:Create(clone, TweenInfo.new(p13.In, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Volume = v8
    }):Play()

    return clone, v8
end

function t1.Bed(p14, _, p16) -- line: 156
    -- upvalues: t3 (copy), loop (copy)
    if not p16 or p14.BedSound then
        if not p16 and p14.BedSound then
            p14:Fade(p14.BedSound, t3.Out)
            p14.BedSound = false
        end
    else
        local v9, v10 = loop(t3)

        p14.BedSound = v9 or false
        p14.BedTarget = v10
    end
end

function t1.Duck(p17, p18, p19) -- line: 167
    -- upvalues: TweenService (copy)
    local BedSound = p17.BedSound

    if BedSound and BedSound.Parent then
        TweenService:Create(BedSound, TweenInfo.new(p19, Enum.EasingStyle.Sine), {
            Volume = p17.BedTarget * p18
        }):Play()
    end
end

function t1.Drone(p20, p21) -- line: 174
    -- upvalues: t4 (copy), loop (copy)
    if not p21 or p20.DroneSound then
        if not p21 and p20.DroneSound then
            p20:Fade(p20.DroneSound, t4.Out)
            p20.DroneSound = false
        end
    else
        p20.DroneSound = loop(t4) or false
    end
end

function t1.Grade(p22, _, p24) -- line: 183
    -- upvalues: Lighting (copy), t2 (copy)
    local GradeEffect = p22.GradeEffect

    if not GradeEffect then
        if p24 <= 0.005 then
            return
        end

        GradeEffect = Instance.new("ColorCorrectionEffect")
        GradeEffect.Name = t2.Name
        GradeEffect.Parent = Lighting
        p22.GradeEffect = GradeEffect
        p22.GradeShare = -1
    end

    if math.abs(p24 - p22.GradeShare) < 0.01 then
        return
    end

    p22.GradeShare = p24
    GradeEffect.TintColor = Color3.new(1, 1, 1):Lerp(t2.Tint, p24)
    GradeEffect.Saturation = t2.Saturation * p24
    GradeEffect.Contrast = t2.Contrast * p24
    GradeEffect.Brightness = t2.Brightness * p24
end

function t1.GradeOut(p25) -- line: 205
    -- upvalues: TweenService (copy), Debris (copy), t2 (copy)
    local GradeEffect = p25.GradeEffect

    p25.GradeEffect = false

    if GradeEffect then
        TweenService:Create(GradeEffect, TweenInfo.new(t2.Out, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Saturation = 0,
            Contrast = 0,
            Brightness = 0,
            TintColor = Color3.new(1, 1, 1)
        }):Play()
        Debris:AddItem(GradeEffect, t2.Out + 0.1)
    end
end

function t1.Impact(p26, _, p28) -- line: 220
    local SceneImpact = p26.SceneImpact

    if SceneImpact then
        task.spawn(SceneImpact, p28)
    end
end

function t1.Rise(_, p30) -- line: 227
    -- upvalues: Show (copy)
    Show.Rise(p30, 190, 4)
    p30.Model.Parent = p30.Folder
end

function t1.Build(p31, p32, p33, p34, p35) -- line: 232
    -- upvalues: Sea (copy), Rig (copy), FX (copy), Show (copy)
    local v12 = p31:Prefab()

    if v12 then
        local clone = v12:Clone()

        clone.Name = "CathedralWraithwhale"

        if FX.Tier() < 1 then
            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("Texture") then
                    descendant:Destroy()
                end
            end
        end

        local Folder = Instance.new("Folder")

        Folder.Name = p35.Presenting and "WraithPresentView" or "WraithEventView"
        Folder.Parent = p35.Parent or workspace

        local Pivot = v12:GetPivot()
        local v13 = Sea.SurfaceY()
        local t6 = {
            Mode = "Show",
            Model = clone,
            Folder = Folder,
            FXParent = p35.Parent,
            Post = Vector3.new(Pivot.X, v13, Pivot.Z),
            Right = Sea.CAST_RIGHT,
            ToShore = -Sea.CAST_AXIS,
            WaterY = v13,
            Noise = math.random() * 100,
            Clock = p34,
            Forced = p35.Forced == true,
            Presenting = p35.Presenting == true,
            Textured = FX.Tier() >= 1
        }

        local function v14() -- line: 267
            -- upvalues: p31 (copy), p32 (copy), p33 (copy), p34 (copy), p35 (copy), clone (copy), t6 (copy), Rig (copy), FX (copy), Show (copy)
            t6.Rig = Rig.Build(clone)
            t6.CFrames = table.create(t6.Rig.Count)
            t6.Sim = Rig.NewSim()
            t6.FX = FX.Build(t6)
            Show.Prepare(t6, p35.Player or p31, p32, p33, p34)
            Rig.Pose(t6, (Show.PoseAt(t6, p34, 0.016666666666666666)))
        end

        local ok, result = pcall(v14)

        if ok then
            return t6
        end

        warn(string.format("[WraithEvent] spawn failed: %s", (tostring(result))))

        if t6.FX then
            t6.FX.Folder:Destroy()
        end

        clone:Destroy()
        Folder:Destroy()

        if not p35.Presenting then
            p31.RetryAt = os.clock() + 15
        end
    else
        warn(string.format("wraith_event_prefab_missing: Prefabs BossEvents[%q]", (tostring(p31:Entry() and p31:Entry().Prefab))))
    end

    return nil
end

function t1.Spawn(p36, p37, p38, p39, p40) -- line: 290
    local v16 = p36:Build(p37, p38, p39, {
        Forced = p40
    })

    if not v16 then
        return nil
    end

    p36.View = v16

    if not v16.Forced then
        v16.Model.Parent = v16.Folder
    end

    return v16
end

function t1.Present(p41, p42) -- line: 302
    -- upvalues: Exact (copy), t1 (copy)
    local v17 = setmetatable({
        View = false,
        GradeEffect = false,
        BedSound = false,
        DroneSound = false,
        SceneImpact = false
    }, {
        __index = t1
    })

    function v17.Bed(_) -- line: 310
    end

    function v17.Drone(_) -- line: 311
    end

    function v17.Grade(_) -- line: 312
    end

    function v17.Duck(_) -- line: 313
    end

    local v18 = Exact()
    local v19 = p41:Build(v18, v18 + 360, 0, {
        Presenting = true,
        Parent = p42,
        Player = v17
    })

    if not v19 then
        return nil
    end

    v19.Cues = {}
    v17.View = v19
    v19.Model.Parent = v19.Folder

    return v19
end

function t1.Remove(p47, p48, p49) -- line: 325
    -- upvalues: FX (copy), Encounter (copy)
    if p47.View == p48 then
        p47.View = false
    end

    Encounter.Dispose(p47, p48)
    p47:Bed(p48, false)

    local Release = FX.Release
    local ok, result = pcall(Release, p48, p49)

    if not ok then
        warn(string.format("[WraithEvent] fx release failed: %s", (tostring(result))))
    end

    p48.Folder:Destroy()
    p47:GradeOut()
end

function t1.ForcedCast(p50) -- line: 339
    -- upvalues: Encounter (copy)
    local _, _, v20 = Encounter.BossFish(p50)

    return v20 and v20.ThrowId
end

function t1.NotifyElsewhere(p51) -- line: 344
    -- upvalues: WorldsConfig (copy)
    local v21 = p51:Entry()
    local Utils = p51.Utils

    if v21 and v21.World and Utils and Utils.Messaging.Message then
        local v22 = WorldsConfig.DisplayNameOf(v21.World)

        if not v22 then
            v22 = tostring(v21.World)
        end

        Utils.Messaging.Message({
            Duration = 6,
            Text = string.format("<font color=\"%s\">%s</font> rose in %s!", v21.Color, v21.DisplayName, v22)
        })
    end
end

function t1.Banner(p52) -- line: 357
    local v23 = p52:Entry()
    local v24 = p52.Controllers and p52.Controllers.Hud.MapNotifications

    if v23 and v24 then
        v24:Event(v23.DisplayName, Color3.fromHex(v23.Color))
    end
end

function t1.Busy(p53) -- line: 365
    -- upvalues: GuiService (copy), HideAll (copy), Dialog (copy)
    local Controllers = p53.Controllers
    local v25, v26

    if Controllers then
        v25 = Controllers.Cutscene
        v26 = Controllers.ThrowCinematic
        Controllers = Controllers.Fishing
    else
        v26 = Controllers
        v25 = Controllers
    end

    local v27 = Controllers and Controllers.AutoFishing

    if not v25 or v25:IsBusy() or v26 and v26.Active or HideAll.IsPushed() then
        return true
    end

    local v28 = if Controllers then Controllers.Charging == true else nil

    if Controllers and v28 or v27 and v27.On == true or Dialog.AnyActive() or GuiService.MenuIsOpen then
        return true
    end

    local v29 = p53.UI and p53.UI.Manager
    local v30 = v29 and v29.Opened
    local v31, v32

    if v30 ~= nil then
        if v30.Frames ~= nil then
            if #v30.Frames > 0 then
                v31 = true
                v32 = true
            else
                v32 = false
            end
        else
            v32 = false
        end
    else
        v31 = false
        v32 = true
    end

    if not v32 then
        v31 = v30.Windows ~= nil and #v30.Windows > 0
    end

    return v31
end

function t1.TryScene(p54, p55) -- line: 385
    if p54:Busy() or os.clock() - p54.BusyAt < 4 then
        return
    end

    local Cutscene = p54.Controllers.Cutscene
    local v33 = p54.PlayerData:Get()

    if v33 and not ((v33.Tutorial or 0) < 100) and (type(v33.BossScenes) ~= "table" or not v33.BossScenes.Wraithwhale) then
        task.spawn(function() -- line: 397
            -- upvalues: p54 (copy), p55 (copy), Cutscene (copy)
            if Cutscene:PlayScene("WraithRise", {
                Wraith = p54,
                View = p55
            }) then
                p54.Events.Client("BossScene"):Fire(true, "Seen", "Wraithwhale")
            end
        end)
    end
end

function t1.Caught(p56) -- line: 404
    p56.CatchAt = os.clock()
end

function t1.TryCatchScene(p57) -- line: 408
    -- upvalues: GuiService (copy), HideAll (copy), Dialog (copy)
    local CatchAt = p57.CatchAt

    if CatchAt then
        if os.clock() - CatchAt > 25 then
            p57.CatchAt = false
        else
            local Controllers = p57.Controllers
            local v34, v35

            if Controllers then
                v34 = Controllers.Cutscene
                v35 = Controllers.ThrowCinematic
                Controllers = Controllers.Fishing
            else
                v35 = Controllers
                v34 = Controllers
            end

            if not (not v34 or v34:IsBusy() or v35 and v35.Active) and not HideAll.IsPushed() and (not Controllers or Controllers.Charging ~= true) and not Dialog.AnyActive() and not GuiService.MenuIsOpen then
                p57.CatchAt = false

                local spawn = task.spawn
                local v36 = v34

                spawn(function() -- line: 428
                    -- upvalues: p57 (copy), v36 (copy)
                    v36:PlayScene("WraithCatch", {
                        Wraith = p57
                    })
                end)
            end
        end
    end
end

function t1.BellsGui(p58) -- line: 433
    -- upvalues: Players (copy), t5 (copy)
    local Bells = p58.Bells

    if Bells and Bells.Gui.Parent then
        return Bells
    end

    local LocalPlayer = Players.LocalPlayer
    local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")

    if not PlayerGui then
        return nil
    end

    local ScreenGui = Instance.new("ScreenGui")

    ScreenGui.Name = "WraithBells"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 6
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Enabled = false

    local Frame = Instance.new("Frame")

    Frame.Name = "Pill"
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.Position = t5.Position
    Frame.Size = t5.Size
    Frame.BackgroundTransparency = 1
    Frame.Parent = ScreenGui

    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

    UIAspectRatioConstraint.AspectRatio = t5.Aspect
    UIAspectRatioConstraint.Parent = Frame

    local UISizeConstraint = Instance.new("UISizeConstraint")

    UISizeConstraint.MinSize = t5.MinSize
    UISizeConstraint.Parent = Frame

    local UIScale = Instance.new("UIScale")

    UIScale.Scale = 0
    UIScale.Parent = Frame

    local t9 = {}

    local function fade(p59, p60) -- line: 466
        -- upvalues: t9 (copy)
        table.insert(t9, {
            Instance = p59,
            Property = p60,
            Base = p59[p60]
        })
    end

    local ImageLabel = Instance.new("ImageLabel")

    ImageLabel.Name = "Icon"
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Position = UDim2.fromScale(0.11, 0.48)
    ImageLabel.Size = UDim2.fromScale(0.24, 1.35)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Image = t5.Icon
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.Parent = Frame
    table.insert(t9, {
        Property = "ImageTransparency",
        Instance = ImageLabel,
        Base = ImageLabel.ImageTransparency
    })

    local function stroke(p61, p62, p63) -- line: 479
        -- upvalues: t9 (copy)
        local UIStroke = Instance.new("UIStroke")

        if p61:IsA("TextLabel") then
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        else
            UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        end

        UIStroke.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        UIStroke.LineJoinMode = Enum.LineJoinMode.Miter
        UIStroke.Thickness = p62
        UIStroke.Color = p63
        UIStroke.Parent = p61
        table.insert(t9, {
            Property = "Transparency",
            Instance = UIStroke,
            Base = UIStroke.Transparency
        })

        return UIStroke
    end

    local function round(p64) -- line: 490
        local UICorner = Instance.new("UICorner")

        UICorner.CornerRadius = UDim.new(1, 0)
        UICorner.Parent = p64
    end

    local function paint(p65, p66) -- line: 495
        p65.Color = ColorSequence.new(p66[1], p66[2])
    end

    local function label(p67, p68, p69, p70, p71, p72, p73) -- line: 498
        -- upvalues: Frame (copy), t9 (copy), stroke (copy), t5 (copy)
        local TextLabel = Instance.new("TextLabel")

        TextLabel.Name = p67
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        TextLabel.Position = UDim2.fromScale(p69, p70)
        TextLabel.Size = UDim2.fromScale(p71, p72)
        TextLabel.BackgroundTransparency = 1
        TextLabel.FontFace = t5.Font
        TextLabel.Text = p68
        TextLabel.TextColor3 = Color3.new(1, 1, 1)
        TextLabel.TextScaled = true
        TextLabel.Parent = Frame
        table.insert(t9, {
            Property = "TextTransparency",
            Instance = TextLabel,
            Base = TextLabel.TextTransparency
        })
        stroke(TextLabel, t5.Outline, t5.TextInk)

        local UIGradient = Instance.new("UIGradient")

        UIGradient.Rotation = 90
        UIGradient.Color = ColorSequence.new(p73[1], p73[2])
        UIGradient.Parent = TextLabel

        return TextLabel, UIGradient
    end

    local v37, v38 = label("Title", t5.Title, 0.6, 0.3, 0.76, 0.56, t5.Violet)
    local v39 = label("Sub", t5.Sub, 0.6, 0.7, 0.62, 0.3, t5.Gold)
    local Frame2 = Instance.new("Frame")

    Frame2.Name = "Track"
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame2.Position = UDim2.fromScale(0.6, 1.06)
    Frame2.Size = UDim2.fromScale(0.6, 0.2)
    Frame2.BackgroundColor3 = Color3.new(0, 0, 0)
    Frame2.BackgroundTransparency = 0.4
    Frame2.BorderSizePixel = 0
    Frame2.Parent = Frame
    table.insert(t9, {
        Property = "BackgroundTransparency",
        Instance = Frame2,
        Base = Frame2.BackgroundTransparency
    })

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(1, 0)
    UICorner.Parent = Frame2
    stroke(Frame2, t5.BarOutline, Color3.new(0, 0, 0))

    local Frame3 = Instance.new("Frame")

    Frame3.Name = "Bar"
    Frame3.AnchorPoint = Vector2.new(0, 0.5)
    Frame3.Position = UDim2.fromScale(0, 0.5)
    Frame3.Size = UDim2.fromScale(1, 1)
    Frame3.BackgroundColor3 = Color3.new(1, 1, 1)
    Frame3.BorderSizePixel = 0
    Frame3.Parent = Frame2
    table.insert(t9, {
        Property = "BackgroundTransparency",
        Instance = Frame3,
        Base = Frame3.BackgroundTransparency
    })

    local UICorner2 = Instance.new("UICorner")

    UICorner2.CornerRadius = UDim.new(1, 0)
    UICorner2.Parent = Frame3
    stroke(Frame3, t5.BarOutline, Color3.new(0, 0, 0))

    local UIGradient = Instance.new("UIGradient")
    local Fill = t5.Fill

    UIGradient.Color = ColorSequence.new(Fill[1], Fill[2])
    UIGradient.Parent = Frame3

    for _, v40 in ipairs(t9) do
        v40.Instance[v40.Property] = 1
    end

    ScreenGui.Parent = PlayerGui

    local t16 = {
        Shown = false,
        Toll = nil,
        ThrowId = nil,
        Gui = ScreenGui,
        Pill = Frame,
        Scale = UIScale,
        Title = v37,
        TitleGradient = v38,
        Sub = v39,
        Bar = Frame3,
        FillGradient = UIGradient,
        Fades = t9
    }

    p58.Bells = t16

    return t16
end

local function fadeBells(p74, p75, p76) -- line: 556
    -- upvalues: TweenService (copy)
    for _, v41 in ipairs(p74.Fades) do
        TweenService:Create(v41.Instance, p76, {
            [v41.Property] = v41.Base + (1 - v41.Base) * p75
        }):Play()
    end
end

function t1.StepBells(p77) -- line: 564
    -- upvalues: Exact (copy), TweenService (copy), BossEventConfig (copy), WorldsConfig (copy), HideAll (copy), t5 (copy), fadeBells (copy)
    local v42 = p77:Entry()
    local v43 = v42 and v42.Bells
    local BellQuery = p77.BellQuery
    local elapsed = os.clock()
    local v44, v45

    if not BellQuery or elapsed - BellQuery.At >= 0.25 then
        local v48 = WorldsConfig.Get(BossEventConfig.ClientWorld() or "")

        v44 = v43 ~= nil and BossEventConfig.DrawnHere("Wraithwhale") == true and not (v48 and v48.NoFishing)

        local Wraithwhale, Wraithwhale2

        if v44 then
            Wraithwhale, Wraithwhale2 = BossEventConfig.BellPhase("Wraithwhale", Exact())
        end

        v45 = {
            At = elapsed,
            Index = Wraithwhale,
            Since = Wraithwhale2
        }
        p77.BellQuery = v45
    else
        v45 = BellQuery
    end

    local Index = v45.Index
    local v49 = if v45.Since then v45.Since + (elapsed - v45.At) else nil
    local Controllers = p77.Controllers
    local v50 = Controllers and Controllers.Cutscene
    local v51, v52

    if Index == nil or v49 == nil then
        v52 = false
    elseif v49 <= v43.Window then
        local v53 = not HideAll.IsPushed()

        if v53 then
            v51 = v50 and v50:IsBusy()
            v52 = not v51
        else
            v52 = v53
        end
    else
        v52 = false
    end

    local Bells = p77.Bells

    if v52 then
        local v54 = p77:BellsGui()

        if v54 then
            local v55 = Controllers and Controllers.ThrowCinematic
            local v56 = Controllers and Controllers.Fishing
            local v57, v58

            if v55 then
                local Active = v55.Active

                if Active then
                    v57 = v56 and v56.Charging == true
                    v58 = not v57 and v55.ThrowId
                else
                    v58 = Active
                end
            else
                v58 = v55
            end

            if not v54.Shown or v54.Toll ~= Index then
                v54.Shown = true
                v54.Toll = Index
                v54.ThrowId = v58 or false
                v54.Gui.Enabled = true
                v54.Title.Text = t5.Title
                v54.TitleGradient.Color = ColorSequence.new(t5.Violet[1], t5.Violet[2])
                v54.FillGradient.Color = ColorSequence.new(t5.Fill[1], t5.Fill[2])
                v54.Sub.Text = t5.Sub
                v54.Scale.Scale = 0.6
                TweenService:Create(v54.Scale, TweenInfo.new(t5.In, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play()
                fadeBells(v54, 0, TweenInfo.new(t5.FadeIn, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
            end

            v54.Bar.Size = UDim2.fromScale(math.clamp(1 - v49 / v43.Window, 0, 1), 1)

            if v58 and v58 ~= v54.ThrowId then
                v54.ThrowId = v58
                v54.Title.Text = t5.Blessed
                v54.TitleGradient.Color = ColorSequence.new(t5.Gold[1], t5.Gold[2])
                v54.FillGradient.Color = ColorSequence.new(t5.FillGold[1], t5.FillGold[2])
                v54.Scale.Scale = 1.18
                TweenService:Create(v54.Scale, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play()
                p77:Play("Bell", 0.9, 0.85)
            end
        end
    elseif Bells and Bells.Shown then
        Bells.Shown = false

        local v60 = TweenInfo.new(t5.Out, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        fadeBells(Bells, 1, v60)

        local tween = TweenService:Create(Bells.Scale, v60, {
            Scale = t5.OutScale
        })

        tween.Completed:Connect(function(p78) -- line: 592
            -- upvalues: Bells (copy)
            if p78 == Enum.PlaybackState.Completed and not Bells.Shown then
                Bells.Gui.Enabled = false
            end
        end)
        tween:Play()
    end
end

function t1.Step(p79, p80) -- line: 633
    -- upvalues: Exact (copy), FX (copy), Show (copy), Encounter (copy)
    local View = p79.View

    if not View then
        return
    end

    local v61 = Exact() - View.StartedAt

    View.Clock = v61

    local v62 = Encounter.Watch(p79, View)

    if View.Mode == "Done" then
        p79:Remove(View, true)
    elseif View.Mode == "Encounter" then
        Encounter.Step(p79, View, p80, v62)
    elseif View.Mode ~= "Gone" and not View.Forced then
        if View.Textured and FX.Tier() < 1 then
            View.Textured = false

            for _, v63 in ipairs(View.Rig.Pieces) do
                for _, v64 in ipairs(v63.Textures) do
                    v64:Destroy()
                end

                table.clear(v63.Textures)
            end
        end

        local CurrentCamera = workspace.CurrentCamera

        if not (CurrentCamera and (CurrentCamera.CFrame.Position - View.Post).Magnitude > 5000) and Show.Step(View, p79, v61, (math.min(p80, 0.1))) then
            p79:Remove(View)
        end
    end
end

function t1.Check(p81) -- line: 670
    -- upvalues: Exact (copy), BossEventConfig (copy), Show (copy), Encounter (copy)
    if p81:Busy() then
        p81.BusyAt = os.clock()
    end

    p81:TryCatchScene()

    local v65 = Exact()
    local Wraithwhale = BossEventConfig.DrawnHere("Wraithwhale")

    if Wraithwhale == nil then
        return
    end

    local v66 = BossEventConfig.IsActive("Wraithwhale", v65)
    local v67 = BossEventConfig.EndsAt("Wraithwhale", v65)
    local v68 = BossEventConfig.StartedAt("Wraithwhale", v65)
    local v69 = v68 or "restored"
    local v70 = p81:ForcedCast()
    local View = p81.View
    local v71 = os.clock() < p81.RetryAt

    if v66 and p81.NotifiedFor ~= v69 then
        p81.NotifiedFor = v69

        if p81.Primed and not Wraithwhale and v68 and v65 - v68 < 20 then
            p81:NotifyElsewhere()
        end
    end

    if not (Wraithwhale or v70 or View and View.Forced) then
        if View then
            p81:Remove(View, true)
        end

        p81.Unseen = v66
    else
        if View and View.Forced and not (View.Cast or View.Mode == "Encounter" or View.Mode == "Gone") then
            p81:Remove(View, true)
            View = nil
        end

        if v66 and Wraithwhale then
            local v72 = v68 or (v67 or v65) - 360
            local v73, v74

            if View then
                if View.Forced then
                    v74 = false
                elseif View.RunKey == v69 then
                    v73 = View
                    v74 = true
                else
                    v74 = false
                end
            else
                v73 = View
                v74 = true
            end

            if not v74 then
                if View.Mode == "Encounter" or View.Mode == "Gone" then
                    v73 = View
                else
                    v73 = nil
                    p81:Remove(View, true)
                end
            end

            if not v73 and not v71 then
                local v75 = v65 - v72

                v73 = p81:Spawn(v72, v67, v75, false)

                if v73 then
                    v73.RunKey = v69

                    if p81.Primed and not p81.Unseen and v68 ~= nil and v75 < 3 then
                        p81:Banner()

                        if v75 < 0.8 then
                            p81:TryScene(v73)
                        end
                    end
                end

                p81.Unseen = false
            end

            if v73 and v67 and not v73.Leave then
                v73.LeaveAt = v67 - Show.LeaveSpec.Done - v73.StartedAt
            end
        elseif View and not View.Forced then
            if View.Mode == "Done" then
                p81:Remove(View, true)
            elseif View.Mode == "Show" and not View.Leave then
                View.LeaveAt = math.min(View.LeaveAt or 1e999, v65 - View.StartedAt)
            end
        end

        if v70 and not p81.View and not v71 then
            local v79 = p81:Spawn(v65 - 360, nil, 360, true)

            if v79 then
                v79.RunKey = false
            end
        end
    end

    p81.Primed = true
    Encounter.Watchdog(p81)
end

function t1.Init(p82) -- line: 752
    -- upvalues: RunService (copy)
    p82:PreloadWhenDue("Wraithwhale", function() -- line: 753
        -- upvalues: p82 (copy)
        return p82:Prefab()
    end)
    RunService.Heartbeat:Connect(function(p83) -- line: 757
        -- upvalues: p82 (copy)
        local StepBells = p82.StepBells
        local ok, result = pcall(StepBells, p82)

        if not ok then
            warn(string.format("[WraithEvent] bells: %s", (tostring(result))))
        end

        local View = p82.View

        if not View then
            return
        end

        local Step = p82.Step
        local ok2, result2 = pcall(Step, p82, p83)

        if ok2 then
            return
        end

        warn(string.format("[WraithEvent] stopped: %s", (tostring(result2))))

        if p82.View == View then
            p82:Remove(View, true)
        end

        p82.RetryAt = os.clock() + 15
    end)
    task.spawn(function() -- line: 776
        -- upvalues: p82 (copy)
        while true do
            local Check = p82.Check
            local ok, result = pcall(Check, p82)

            if not ok then
                warn(string.format("[WraithEvent] check failed: %s", (tostring(result))))
            end

            task.wait(0.5)
        end
    end)
end

return t1
