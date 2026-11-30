-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local Exact = require(ReplicatedStorage.Shared.Modules.Time).Exact
local BossEventConfig = require(ReplicatedStorage.Shared.Config.BossEventConfig)
local RaidConfig = require(ReplicatedStorage.Shared.Config.RaidConfig)
local PotionConfig = require(ReplicatedStorage.Shared.Config.PotionConfig)
local PrefabFolder = require(ReplicatedStorage.Shared.Modules.World.PrefabFolder)
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Rig = require(script:WaitForChild("Rig"))
local FX = require(script:WaitForChild("FX"))
local Show = require(script:WaitForChild("Show"))
local Shoal = require(script:WaitForChild("Shoal"))
local Rolls = require(script:WaitForChild("Rolls"))
local t1 = {
    View = false,
    Primed = false,
    RetryAt = 0,
    Points = 0,
    Result = false,
    RewardImages = {},
    Bar = false,
    OwnOrbAt = 0,
    Synced = false,
    OrbBudget = 0,
    Feast = false,
    CastInfo = {},
    StealInfo = {
        NextAt = 0,
        Last = false
    },
    ShakeNow = 0,
    ShakeHeld = false,
    ShakeFrame = {},
    Kit = {
        Rig = Rig,
        FX = FX,
        Show = Show,
        Shoal = Shoal,
        Rolls = Rolls
    }
}
local Event, Attributes = RaidConfig.Event, RaidConfig.Attributes
local _ = {
    Near = 600,
    Far = 1400,
    Floor = 0.35
}
local t2 = {
    Rumble = "RiptideSovereignRumble",
    Far = "RiptideSovereignFar",
    Breach = "RiptideSovereignBreach",
    Call = "RiptideSovereign",
    Crest = "RiptideSovereignCrest",
    Whoosh = "RiptideSovereignWhoosh",
    Crash = "RiptideSovereignCrash",
    Surface = "RiptideSovereignSurface",
    Dive = "RiptideSovereignDive",
    Charge = "RiptideSovereignCharge",
    Fire = "RiptideSovereignFire",
    Boom = "RiptideSovereignBoom",
    Chomp = "RiptideSovereignChomp",
    Gulp = "RiptideSovereignGulp",
    Slap = "RiptideSovereignSlap",
    Song = "RiptideSovereignSong"
}
local _ = {
    PerSecond = 3,
    OwnQuiet = 0.5
}
local _ = {
    Chance = 0.25,
    Gap = 45,
    Rest = true,
    Take = 3,
    Gain = 0.5
}
local _ = {
    Name = "RaidEventShake",
    After = 2,
    Decay = 3.5,
    Rate = 17,
    MaxDeg = 1.2,
    Floor = 0.01,
    Near = 450,
    Far = 1500
}
local _ = {
    Name = "RaidBar",
    Title = "Feed the Sovereign",
    Own = "%s %d%%  You: %d",
    Surge = "Tide Surge! x%d Luck %d",
    Calm = "The Sovereign is full!",
    Feast = "It devoured the shoal! +%d",
    FeastSeconds = 2.5,
    FeastPulse = 1.1,
    Fill = 0.4,
    Fade = 0.35,
    From = 0.85,
    Pulse = 1.04,
    PulseSeconds = 0.1
}

function t1.Entry(_) -- line: 93
    -- upvalues: BossEventConfig (copy), Event (copy)
    return BossEventConfig.Events[Event]
end

function t1.Prefab(p2) -- line: 97
    -- upvalues: PrefabFolder (copy)
    local v1 = p2:Entry()
    local v2 = v1 and PrefabFolder.Get("BossEvents", 5)
    local v3 = v2 and v2:FindFirstChild(v1.Prefab)

    return if v3 and v3:IsA("Model") and v3.PrimaryPart then v3 else nil
end

function t1.State(_) -- line: 104
    -- upvalues: RaidConfig (copy), Attributes (copy)
    return {
        Tide = workspace:GetAttribute(Attributes.Tide) or 0,
        Points = workspace:GetAttribute(Attributes.Points) or 0,
        Goal = workspace:GetAttribute(Attributes.Goal) or 0,
        SurgeEnds = workspace:GetAttribute(Attributes.Surge),
        SurgeShow = workspace:GetAttribute(Attributes.SurgeShow),
        CalmedAt = workspace:GetAttribute(Attributes.Calmed),
        Shoal = workspace:GetAttribute(Attributes.Shoal),
        Feast = workspace:GetAttribute(Attributes.Feast),
        FeastPoints = workspace:GetAttribute(Attributes.FeastPoints) or 0,
        SurgeSeconds = RaidConfig.Surge.Seconds,
        LeaveSeconds = RaidConfig.LeaveSeconds
    }
end

function t1.Anchor(_, p5) -- line: 120
    local Frame = p5.Frame

    if p5.Chase and p5.Chase.Lane and Frame and Frame.Root then
        return Frame.Root.Position
    end

    return p5.Post
end

function t1.Cast(p6) -- line: 128
    -- upvalues: Sea (copy), Show (copy)
    local v4 = p6.Controllers and p6.Controllers.ThrowCinematic

    if not v4 or not v4.Active or not v4.ActiveLanding or not v4.ArcFrom or v4.BossIndex then
        return nil
    end

    local ArcFrom, ActiveLanding = v4.ArcFrom, v4.ActiveLanding
    local v7 = Vector3.new(ActiveLanding.X - ArcFrom.X, 0, ActiveLanding.Z - ArcFrom.Z)

    if v7.Magnitude < Show.CHASE.MinCast then
        return nil
    end

    local CastInfo = p6.CastInfo

    CastInfo.From = ArcFrom
    CastInfo.Bait = v4.HangPoint or ActiveLanding
    CastInfo.Axis = v7.Unit
    CastInfo.Far = -Sea.CAST_RIGHT
    CastInfo.Id = v4.ThrowId

    return CastInfo
end

function t1.Play(p7, p8, p9, p10) -- line: 148
    -- upvalues: SoundService (copy), Debris (copy), SFXFolder (copy)
    local CurrentCamera = workspace.CurrentCamera
    local View = p7.View

    if not CurrentCamera or View and (CurrentCamera.CFrame.Position - p7:Anchor(View)).Magnitude > 3200 or not p8 then
        return nil
    end

    local v8 = SoundService:FindFirstChild(p8, true)

    if not (v8 and v8:IsA("Sound")) then
        return nil
    end

    local v9 = p9 or 1

    if p10 then
        v9 *= 1 - 0.65 * math.clamp(((CurrentCamera.CFrame.Position - p10).Magnitude - 600) / 800, 0, 1)
    end

    local clone = v8:Clone()

    clone.Volume *= v9
    clone.Looped = false
    clone.Parent = SFXFolder()
    clone:Play()
    clone.Ended:Once(function() -- line: 172
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    Debris:AddItem(clone, 30)

    return clone
end

function t1.Shake(p11, p12, p13) -- line: 179
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local v12 = 1 - math.clamp(((CurrentCamera.CFrame.Position - p13).Magnitude - 450) / 1050, 0, 1)

    p11.ShakeNow = math.min(math.max(p11.ShakeNow, p12 * v12), 1.2)
end

function t1.Unrattle(p14) -- line: 189
    local ShakeHeld = p14.ShakeHeld

    if not ShakeHeld then
        return
    end

    p14.ShakeHeld = false

    local CurrentCamera = workspace.CurrentCamera

    if CurrentCamera and CurrentCamera.CFrame == ShakeHeld.Shaken then
        CurrentCamera.CFrame = ShakeHeld.Clean
    end
end

function t1.Rattle(p15, p16) -- line: 201
    local ShakeNow = p15.ShakeNow

    if ShakeNow <= 0.01 or not p15.View then
        p15.ShakeNow = 0
    else
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            local _CFrame = CurrentCamera.CFrame
            local v15 = os.clock() * 17

            CurrentCamera.CFrame = _CFrame * CFrame.Angles(math.rad(math.noise(v15, 0.5) * 2 * ShakeNow), math.rad(math.noise(0.5, v15) * 2 * ShakeNow), 0)

            local ShakeFrame = p15.ShakeFrame

            ShakeFrame.Clean = _CFrame
            ShakeFrame.Shaken = CurrentCamera.CFrame
            p15.ShakeHeld = ShakeFrame
            p15.ShakeNow = ShakeNow * math.exp(-p16 * 3.5)
        end
    end
end

function t1.BarOf(p17) -- line: 221
    -- upvalues: Players (copy)
    local Bar = p17.Bar

    if Bar and Bar.Frame:IsDescendantOf(game) then
        return Bar
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local HUD = PlayerGui and PlayerGui:FindFirstChild("HUD")
    local Header = HUD and HUD:FindFirstChild("Header")
    local Container = Header and Header:FindFirstChild("Container")
    local RaidBar = Container and Container:FindFirstChild("RaidBar")
    local Container2 = RaidBar and RaidBar:FindFirstChild("Container")
    local v20, v21

    if Container2 then
        v20 = Container2:FindFirstChild("Fill")
        v21 = Container2:FindFirstChild("Info")
    else
        v21 = Container2
        v20 = Container2
    end

    local UIScale = RaidBar and RaidBar:FindFirstChildOfClass("UIScale")

    if not (v20 and v21 and UIScale and Container2:IsA("CanvasGroup")) then
        return nil
    end

    local t3 = {
        Shown = false,
        Share = -1,
        Text = "",
        Frame = RaidBar,
        Container = Container2,
        Fill = v20,
        Info = v21,
        Scale = UIScale
    }

    RaidBar.Visible = false

    local Open = RaidBar:FindFirstChild("Open")

    if Open and Open:IsA("GuiButton") then
        Open.MouseButton1Click:Connect(function() -- line: 242
            -- upvalues: p17 (copy)
            p17.UI:Open("Raid")
        end)
    end

    p17.Bar = t3

    return t3
end

function t1.ShowBar(p18, p19) -- line: 250
    -- upvalues: TweenService (copy)
    local v22 = p18:BarOf()

    if not v22 or v22.Shown == p19 then
        return
    end

    v22.Shown = p19

    local v23 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    if p19 then
        v22.Container.GroupTransparency = 1
        v22.Scale.Scale = 0.85
        v22.Frame.Visible = true
        TweenService:Create(v22.Container, v23, {
            GroupTransparency = 0
        }):Play()
        TweenService:Create(v22.Scale, v23, {
            Scale = 1
        }):Play()
    else
        local tween = TweenService:Create(v22.Container, v23, {
            GroupTransparency = 1
        })

        tween.Completed:Once(function() -- line: 265
            -- upvalues: v22 (copy)
            if not v22.Shown then
                v22.Frame.Visible = false
            end
        end)
        tween:Play()
    end
end

function t1.PulseBar(p20, p21) -- line: 274
    -- upvalues: TweenService (copy)
    local Bar = p20.Bar

    if Bar and Bar.Shown and not (Bar.Scale.Scale < 0.999) and not (Bar.Scale.Scale > 1.001) then
        local v24 = if p21 then 0.25 else 0.1

        TweenService:Create(Bar.Scale, TweenInfo.new(v24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true), {
            Scale = p21 or 1.04
        }):Play()
    end
end

function t1.FillBar(p22, p23, p24) -- line: 283
    -- upvalues: TweenService (copy), RaidConfig (copy)
    local v25 = p22:BarOf()

    if not v25 then
        return
    end

    local v26 = if p23.Goal > 0 then math.clamp(p23.Points / p23.Goal, 0, 1) else 0

    if v26 ~= v25.Share then
        v25.Share = v26
        TweenService:Create(v25.Fill, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(v26, 1)
        }):Play()
    end

    local v28 = if p23.CalmedAt then "The Sovereign is full!"
        elseif p23.SurgeEnds and p24 < p23.SurgeEnds then string.format("Tide Surge! x%d Luck %d", RaidConfig.Surge.Luck, (math.ceil(p23.SurgeEnds - p24)))
        elseif p22.Feast and p22.Feast.Until > os.clock() then string.format("It devoured the shoal! +%d", p22.Feast.Points)
        elseif p22.Points > 0 then string.format("%s %d%%  You: %d", "Feed the Sovereign", math.floor(v26 * 100), p22.Points)
        else string.format("%s %d%%", "Feed the Sovereign", (math.floor(v26 * 100)))

    if v28 ~= v25.Text then
        v25.Text = v28
        v25.Info.Text = v28
    end
end

function t1.Build(p25, p26, p27) -- line: 311
    -- upvalues: Exact (copy), Sea (copy), Rig (copy), FX (copy), Show (copy), Shoal (copy), Attributes (copy)
    local v32 = p25:Prefab()

    if v32 then
        local clone = v32:Clone()

        clone.Name = "RiptideSovereign"

        local v33 = FX.Tier() >= 1

        if not v33 then
            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("Texture") then
                    descendant:Destroy()
                end
            end
        end

        local Folder = Instance.new("Folder")

        Folder.Name = "RaidEventView"
        Folder.Parent = workspace

        local _CFrame = v32.PrimaryPart.CFrame
        local v34 = _CFrame * CFrame.new(0, 0, Show.STATION.Back)
        local v35 = Sea.SurfaceY()
        local t4 = {
            Last = false,
            Model = clone,
            Folder = Folder,
            Pivot = _CFrame,
            Post = Vector3.new(v34.X, v35, v34.Z),
            CueList = {},
            FeastSeen = workspace:GetAttribute(Attributes.Feast),
            WaterY = v35,
            StartedAt = p26,
            EndsAt = p27,
            Textured = v33,
            Seen = workspace:GetAttribute(Attributes.Points) or 0
        }

        local function v36() -- line: 347
            -- upvalues: p25 (copy), clone (copy), t4 (copy), Exact (copy), Rig (copy), FX (copy), Show (copy), Shoal (copy)
            t4.Rig = Rig.new(clone)
            t4.FX = FX.Build(t4)
            t4.Shoal = Shoal.Build(t4)
            Show.Prepare(t4)

            local v37 = Show.Frame(t4, Exact(), 0.016666666666666666, p25:State(), nil)

            t4.Rig:Step(0.016666666666666666, v37.Root, 0, v37.Pose)
        end

        local ok, result = pcall(v36)

        if ok then
            clone.Parent = Folder
            p25.View = t4

            return t4
        end

        warn(string.format("[RaidEvent] spawn failed: %s", (tostring(result))))
        clone:Destroy()
        Folder:Destroy()
        p25.RetryAt = os.clock() + 15
    else
        warn(string.format("raid_event_prefab_missing: Prefabs BossEvents[%q]", (tostring(p25:Entry() and p25:Entry().Prefab))))
    end

    return nil
end

function t1.Remove(p28, p29) -- line: 367
    if p28.View == p29 then
        p28.View = false
    end

    p29.Folder:Destroy()
    p28:ShowBar(false)
end

function t1.Banner(p30) -- line: 375
    local v39 = p30:Entry()
    local v40 = p30.Controllers and p30.Controllers.Hud.MapNotifications

    if v39 and v40 then
        v40:Event(v39.DisplayName, Color3.fromHex(v39.Color))
    end
end

function t1.Target(_) -- line: 383
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local v41 = Character and Character.PrimaryPart

    return v41 and v41.Position
end

function t1.Cues(p32, p33, p34, p35) -- line: 389
    -- upvalues: FX (copy), Show (copy), t2 (copy)
    local Last = p33.Last

    if not Last or p35 - Last > 1.5 then
        return
    end

    local CueList = p33.CueList

    if not p33.CuesAt or p35 - p33.CuesAt >= 0.25 then
        p33.CuesAt = p35
        Show.Cues(p33, p34, CueList)
    end

    local v42 = if not (p33.Frame and p33.Frame.Root) then p33.Post else p33.Frame.Root.Position

    for _, v43 in ipairs(CueList) do
        if Last < v43.At and v43.At <= p35 then
            if v43.Sound then
                p32:Play(t2[v43.Sound], v43.Gain, v42)
            end

            if v43.Burst then
                FX.Burst(p33, v43.Burst)
            end
        end
    end
end

function t1.Feasted(p36, p37, p38) -- line: 416
    local Feast = p38.Feast

    if Feast ~= p37.FeastSeen then
        p37.FeastSeen = Feast

        if Feast and p38.FeastPoints > 0 then
            p36.Feast = {
                Points = p38.FeastPoints,
                Until = os.clock() + 2.5
            }
            p36:PulseBar(1.1)
        end
    end
end

function t1.Orbs(p39, p40, p41, p42) -- line: 428
    -- upvalues: Players (copy), FX (copy)
    p39.OrbBudget = math.min(p39.OrbBudget + 3 * p42, 3)

    local Seen = p40.Seen

    p40.Seen = p41.Points

    if p41.Points <= Seen or p39.OrbBudget < 1 or os.clock() - p39.OwnOrbAt < 0.5 then
        return
    end

    local t5 = {}

    for _, player in ipairs(Players:GetPlayers()) do
        local v45 = player ~= Players.LocalPlayer and player.Character and player.Character.PrimaryPart

        if v45 then
            table.insert(t5, v45.Position)
        end
    end

    if #t5 ~= 0 then
        p39.OrbBudget -= 1
        FX.Orb(p40, t5[math.random(#t5)], false)
    end
end

function t1.Fed(p43, p44, p45) -- line: 449
    -- upvalues: FX (copy)
    local v46 = p43.Points < p44 and p43.Synced

    p43.Points = p44
    p43.Synced = true

    if v46 then
        p43:PulseBar()
    end

    local View = p43.View
    local v47 = p43:Target()
    local CurrentCamera = workspace.CurrentCamera
    local v48 = CurrentCamera and View and (CurrentCamera.CFrame.Position - View.Post).Magnitude <= 5000

    if v46 and v48 and v47 then
        p43.OwnOrbAt = os.clock()
        FX.Orb(View, v47, p45)
    end
end

function t1.Steal(p46, p47, p48, p49) -- line: 466
    -- upvalues: Show (copy)
    if not p48 then
        return
    end

    local Chase = p47.Chase
    local StealInfo = p46.StealInfo
    local ThrowCinematic = p46.Controllers.ThrowCinematic
    local Steal = Show.CHASE.Steal

    if StealInfo.Id == p48.Id then
        if StealInfo.BiteAt and StealInfo.BiteAt <= p49 then
            StealInfo.BiteAt = nil

            local Frame = p47.Frame
            local v49 = ThrowCinematic.Sub and ThrowCinematic.Sub.FishSchool

            if v49 and Chase.Lane and Chase.Hide <= 0 and Frame and Frame.Root and ThrowCinematic.PullStart and not ThrowCinematic.ReelRequested then
                local v50 = p47.Rig:Mouth(Frame.Root)

                v49:Devour(3, p48.Bait.Y, v50)
            end
        end
    elseif ThrowCinematic.PullStart and Chase.Lane and Chase.Hide <= 0 and not Chase.BeamAt then
        StealInfo.Id = p48.Id
        StealInfo.BiteAt = nil

        local v51 = StealInfo.Last or p49 < StealInfo.NextAt

        StealInfo.Last = false

        if not (v51 or math.random() >= 0.25) then
            StealInfo.Last = true
            StealInfo.NextAt = p49 + 45
            StealInfo.BiteAt = p49 + Steal.Bite
            Chase.StealAt = p49
            Chase.BeamNext = math.max(Chase.BeamNext or 0, p49 + Steal.In + Steal.Hold + Steal.Out)
        end
    end
end

function t1.Step(p50, p51) -- line: 505
    -- upvalues: Exact (copy), FX (copy), Show (copy), Shoal (copy)
    local View = p50.View

    if not View then
        return
    end

    local v54 = Exact()
    local v55 = p50:State()

    p50:FillBar(v55, v54)

    if View.Textured and FX.Tier() < 1 then
        View.Textured = false

        for _, descendant in ipairs(View.Model:GetDescendants()) do
            if descendant:IsA("Texture") then
                descendant:Destroy()
            end
        end
    end

    p50:Feasted(View, v55)

    local CurrentCamera = workspace.CurrentCamera
    local v56 = p50:Cast()
    local Chase = View.Chase
    local v57 = Chase.Lane or Chase.Hide > 0

    if CurrentCamera and not v56 and not v57 and (CurrentCamera.CFrame.Position - View.Post).Magnitude > 5000 then
        View.Last = v54
    else
        View.Pending = (View.Pending or 0) + p51

        if CurrentCamera and not v56 and not v57 then
            local Magnitude = (CurrentCamera.CFrame.Position - View.Post).Magnitude
            local v58 = if not p50.BossEvent:InView(View.Post, 120) then 0.5 elseif Magnitude > 1500 then 0.06666666666666667 else 0

            if View.Pending < v58 then
                return
            end
        end

        local Pending = View.Pending

        View.Pending = 0
        p50:Steal(View, v56, v54)

        local v59 = math.min(Pending, 0.1)
        local v60 = Show.Frame(View, v54, v59, v55, p50:Target(), v56)

        View.Rig:Step(v59, v60.Root, v54 - View.StartedAt, v60.Pose)
        FX.Step(View, v59, v60, v55.Tide)
        Shoal.Step(View, Show, v59, v54, v55, FX.Tier(), v60.Mode)
        p50:Cues(View, v55, v54)
        View.Last = v54
        p50:Orbs(View, v55, v59)
    end
end

function t1.RewardImage(p52, p53) -- line: 553
    -- upvalues: RaidConfig (copy), PotionConfig (copy)
    local RewardImages = p52.RewardImages

    if RewardImages[p53] then
        return RewardImages[p53]
    end

    local v61 = RaidConfig.Rewards[p53]
    local result

    if v61 then
        local v62 = v61.Type == "Potion" and PotionConfig.Get(v61.Name)
        local v63 = if not (v62 and v62.Item) then v61.Name else v62.Item

        local function v64() -- line: 563
            -- upvalues: p52 (copy), v63 (copy)
            return p52.Content.Images:Icon({
                Name = v63
            }, nil)
        end

        local ok

        ok, result = pcall(v64)

        if not ok or type(result) ~= "string" then
            result = ""
        end
    else
        result = ""
    end

    RewardImages[p53] = result

    return result
end

function t1.Reveal(p54, p55) -- line: 574
    -- upvalues: Rolls (copy)
    Rolls.Show(p55, function(p56) -- line: 575
        -- upvalues: p54 (copy)
        return p54:RewardImage(p56)
    end, function(p57) -- line: 577
        -- upvalues: p54 (copy)
        p54:Play(p57)
    end)
end

function t1.Check(p58) -- line: 582
    -- upvalues: Exact (copy), BossEventConfig (copy), RaidConfig (copy), Show (copy), Rolls (copy), Event (copy), Attributes (copy)
    local v65 = Exact()
    local v66 = BossEventConfig.DrawnHere(Event)

    if v66 == nil then
        return
    end

    local v67 = BossEventConfig.IsActive(Event, v65)
    local v68 = BossEventConfig.EndsAt(Event, v65)
    local v69 = BossEventConfig.StartedAt(Event, v65)
    local v70 = v69 or "restored"
    local View = p58.View

    if v67 and v66 then
        local Attribute = workspace:GetAttribute(Attributes.Origin)
        local View2

        if View then
            if View.RunKey == v70 then
                if type(Attribute) ~= "number" or View.Origin == Attribute then
                    View2 = View
                else
                    p58:Remove(View)
                end
            else
                p58:Remove(View)
            end
        else
            View2 = View
        end

        local v71
        local v72 = View2

        if View2 then
        elseif os.clock() >= p58.RetryAt then
            v71 = if type(Attribute) == "number" then Attribute else v69 or (v68 or v65) - RaidConfig.RestoredSeconds
            v72 = p58:Build(v71, v68)

            if v72 then
                v72.RunKey = v70
                v72.Origin = v71
                p58.Points = 0
                p58.Synced = false
                p58.Result = false
                Rolls.Hide(true)
                p58.Feast = false
                p58.Events.Client("Raid"):Fire(true, "Sync")

                if p58.Primed and v69 ~= nil and v65 - v71 < 3 then
                    p58:Banner()
                end
            end
        end

        if v72 then
            v72.EndsAt = v68
            p58:ShowBar(v65 - v72.StartedAt > Show.ENTER.Hidden)
        end
    elseif View then
        p58:Remove(View)
    end

    p58.Primed = true
end

function t1.Init(p59) -- line: 631
    -- upvalues: RunService (copy), Rolls (copy), Event (copy)
    Rolls.OnOpen = function() -- line: 632
        -- upvalues: p59 (copy)
        p59.UI:Open("Raid")
    end

    p59:PreloadWhenDue(Event, function() -- line: 636
        -- upvalues: p59 (copy)
        return p59:Prefab()
    end)
    p59.Events.Client("Raid"):Connect(function(p60, p61, p62, p63) -- line: 640
        -- upvalues: p59 (copy)
        if p60 == "Points" and type(p61) == "number" then
            p59:Fed(p61, p62 == true)
        elseif p60 == "Result" then
            p59.Result = {
                Tier = p61,
                Picks = p62,
                Points = p63
            }
            p59:Reveal(p59.Result)
        end
    end)
    RunService.Heartbeat:Connect(function(p64) -- line: 649
        -- upvalues: p59 (copy)
        local View = p59.View

        if not View then
            return
        end

        local Step = p59.Step
        local ok, result = pcall(Step, p59, p64)

        if ok then
            return
        end

        warn(string.format("[RaidEvent] stopped: %s", (tostring(result))))

        if p59.View == View then
            p59:Remove(View)
        end

        p59.RetryAt = os.clock() + 15
    end)
    RunService:BindToRenderStep("RaidEventShakeUndo", Enum.RenderPriority.Camera.Value - 1, function() -- line: 664
        -- upvalues: p59 (copy)
        p59:Unrattle()
    end)
    RunService:BindToRenderStep("RaidEventShake", Enum.RenderPriority.Camera.Value + 2, function(p65) -- line: 667
        -- upvalues: p59 (copy)
        p59:Rattle(p65)
    end)
    task.spawn(function() -- line: 671
        -- upvalues: p59 (copy)
        while true do
            local Check = p59.Check
            local ok, result = pcall(Check, p59)

            if not ok then
                warn(string.format("[RaidEvent] check failed: %s", (tostring(result))))
            end

            task.wait(0.5)
        end
    end)
end

return t1
