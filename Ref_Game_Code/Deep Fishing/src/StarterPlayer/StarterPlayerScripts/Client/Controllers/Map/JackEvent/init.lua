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
    DroneSound = false,
    SceneImpact = false,
    BusyAt = 0
}
local _ = {
    Name = "JackRise",
    Before = 0.8,
    TutorialDone = 100,
    Idle = 4
}
local _ = {
    Depth = 170,
    Time = 3.5
}
local t2 = {
    Name = "JackEventGrade",
    Saturation = -0.12,
    Contrast = 0.08,
    Brightness = -0.02,
    Out = 2.5,
    Tint = Color3.fromRGB(226, 222, 255)
}
local _ = {
    Near = 300,
    Far = 1300,
    Floor = 0.35
}
local t3 = {
    Name = "JackGhosts",
    Gain = 1,
    Speed = 1,
    In = 2.5,
    Out = 2
}
local t4 = {
    Name = "JackGhosts",
    Gain = 1.1,
    Speed = 0.6,
    In = 2,
    Out = 0.8
}

function t1.Entry(_) -- line: 51
    -- upvalues: BossEventConfig (copy)
    return BossEventConfig.Events.JackOLure
end

function t1.Prefab(p2) -- line: 55
    -- upvalues: PrefabFolder (copy)
    local v1 = p2:Entry()
    local v2 = v1 and PrefabFolder.Get("BossEvents", 5)
    local v3 = v2 and v2:FindFirstChild(v1.Prefab)

    return if v3 and v3:IsA("Model") then v3 else nil
end

function t1.Play(p3, p4, p5, p6, p7, p8) -- line: 62
    -- upvalues: SoundService (copy), Debris (copy), SFXFolder (copy)
    local CurrentCamera = workspace.CurrentCamera
    local View = p3.View

    if not CurrentCamera or View and (CurrentCamera.CFrame.Position - View.Post).Magnitude > 3000 then
        return nil
    end

    local v4 = SoundService:FindFirstChild(p4, true)

    if not (v4 and v4:IsA("Sound")) then
        return nil
    end

    local v5 = p5 or 1

    if p7 then
        v5 *= 1 - 0.65 * math.clamp(((CurrentCamera.CFrame.Position - p7).Magnitude - 300) / 1000, 0, 1)
    end

    local clone = v4:Clone()

    clone.Volume *= v5
    clone.PlaybackSpeed = p6 or 1
    clone.Looped = false
    clone.Parent = SFXFolder()
    clone:Play()
    clone.Ended:Once(function() -- line: 84
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    Debris:AddItem(clone, 30)

    if p8 then
        p3:Fade(clone, 0.6, p8)
    end

    return clone
end

function t1.Fade(_, p10, p11, p12) -- line: 94
    -- upvalues: TweenService (copy), Debris (copy)
    if p10 then
        local function go() -- line: 98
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

local function loop(p13) -- line: 111
    -- upvalues: SoundService (copy), TweenService (copy), SFXFolder (copy)
    local v7 = SoundService:FindFirstChild(p13.Name, true)

    if not (v7 and v7:IsA("Sound")) then
        return nil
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

    return clone
end

function t1.Bed(p14, _, p16) -- line: 127
    -- upvalues: t3 (copy), loop (copy)
    if not p16 or p14.BedSound then
        if not p16 and p14.BedSound then
            p14:Fade(p14.BedSound, t3.Out)
            p14.BedSound = false
        end
    else
        p14.BedSound = loop(t3) or false
    end
end

function t1.Drone(p17, p18) -- line: 136
    -- upvalues: t4 (copy), loop (copy)
    if not p18 or p17.DroneSound then
        if not p18 and p17.DroneSound then
            p17:Fade(p17.DroneSound, t4.Out)
            p17.DroneSound = false
        end
    else
        p17.DroneSound = loop(t4) or false
    end
end

function t1.Grade(p19, _, p21) -- line: 145
    -- upvalues: Lighting (copy), t2 (copy)
    local GradeEffect = p19.GradeEffect

    if not GradeEffect then
        if p21 <= 0.005 then
            return
        end

        GradeEffect = Instance.new("ColorCorrectionEffect")
        GradeEffect.Name = t2.Name
        GradeEffect.Parent = Lighting
        p19.GradeEffect = GradeEffect
        p19.GradeShare = -1
    end

    if math.abs(p21 - p19.GradeShare) < 0.01 then
        return
    end

    p19.GradeShare = p21
    GradeEffect.TintColor = Color3.new(1, 1, 1):Lerp(t2.Tint, p21)
    GradeEffect.Saturation = t2.Saturation * p21
    GradeEffect.Contrast = t2.Contrast * p21
    GradeEffect.Brightness = t2.Brightness * p21
end

function t1.GradeOut(p22) -- line: 167
    -- upvalues: TweenService (copy), Debris (copy), t2 (copy)
    local GradeEffect = p22.GradeEffect

    p22.GradeEffect = false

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

function t1.Impact(p23, _, p25) -- line: 182
    local SceneImpact = p23.SceneImpact

    if SceneImpact then
        task.spawn(SceneImpact, p25)
    end
end

function t1.Rise(_, p27) -- line: 189
    -- upvalues: Show (copy)
    Show.Rise(p27, 170, 3.5)
    p27.Model.Parent = p27.Folder
end

function t1.Spawn(p28, p29, p30, p31, p32) -- line: 194
    -- upvalues: Sea (copy), Rig (copy), FX (copy), Show (copy)
    local v10 = p28:Prefab()

    if v10 then
        local clone = v10:Clone()

        clone.Name = "JackOLureAngler"

        if FX.Tier() < 1 then
            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("Texture") then
                    descendant:Destroy()
                end
            end
        end

        local Folder = Instance.new("Folder")

        Folder.Name = "JackEventView"
        Folder.Parent = workspace

        local Pivot = v10:GetPivot()
        local v11 = Sea.SurfaceY()
        local t5 = {
            Mode = "Show",
            Model = clone,
            Folder = Folder,
            Post = Vector3.new(Pivot.X, v11, Pivot.Z),
            Right = Sea.CAST_RIGHT,
            ToShore = -Sea.CAST_AXIS,
            WaterY = v11,
            Noise = math.random() * 100,
            Clock = p31,
            Forced = p32 == true,
            Textured = FX.Tier() >= 1
        }

        local function v12() -- line: 228
            -- upvalues: p28 (copy), p29 (copy), p30 (copy), p31 (copy), clone (copy), t5 (copy), Rig (copy), FX (copy), Show (copy)
            t5.RestRoot = clone.PrimaryPart.CFrame
            t5.Rig = Rig.Build(clone)
            t5.CFrames = table.create(t5.Rig.Count)
            t5.Sim = Rig.NewSim()
            t5.FX = FX.Build(t5)
            Show.Prepare(t5, p28, p29, p30, p31)
            Rig.Pose(t5, (Show.PoseAt(t5, p31, 0.016666666666666666)))
        end

        local ok, result = pcall(v12)

        if ok then
            p28.View = t5

            if not t5.Forced then
                clone.Parent = Folder
            end

            return t5
        end

        warn(string.format("[JackEvent] spawn failed: %s", (tostring(result))))

        if t5.FX then
            t5.FX.Folder:Destroy()
        end

        clone:Destroy()
        Folder:Destroy()
        p28.RetryAt = os.clock() + 15
    else
        warn(string.format("jack_event_prefab_missing: Prefabs BossEvents[%q]", (tostring(p28:Entry() and p28:Entry().Prefab))))
    end

    return nil
end

function t1.Present(p33, p34) -- line: 254
    -- upvalues: Sea (copy), Rig (copy), FX (copy), Show (copy), t1 (copy)
    local v14 = p33:Prefab()

    if v14 then
        local SoundTag = p34.SoundTag
        local v15 = setmetatable({
            View = false,
            GradeEffect = false,
            BedSound = false,
            DroneSound = false,
            Presenting = true,
            SceneImpact = p34.Impact or false
        }, {
            __index = t1
        })

        function v15.Play(p35, p36, p37, p38, p39, p40) -- line: 268
            -- upvalues: p34 (copy), SoundTag (copy), t1 (copy)
            local v16 = t1.Play(p35, p36, p37, p38, p39, p40)

            if v16 then
                if SoundTag then
                    v16:SetAttribute(SoundTag, true)
                end

                if p34.Parent then
                    v16.Parent = p34.Parent
                end
            end

            return v16
        end

        function v15.Bed(_) -- line: 280
        end

        function v15.Drone(_) -- line: 281
        end

        local clone = v14:Clone()

        clone.Name = "JackOLurePresent"

        if FX.Tier() < 1 then
            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("Texture") then
                    descendant:Destroy()
                end
            end
        end

        local v17 = p34.Offset or Vector3.new(0, 0, 0)

        clone:PivotTo(v14:GetPivot() + v17)

        local Folder = Instance.new("Folder")

        Folder.Name = "JackPresentView"
        Folder.Parent = p34.Parent or workspace

        local Pivot = v14:GetPivot()
        local v18 = Sea.SurfaceY()
        local t8 = {
            Mode = "Show",
            Noise = 17,
            Clock = 0,
            Forced = false,
            Model = clone,
            Folder = Folder,
            Post = Vector3.new(Pivot.X, v18, Pivot.Z) + v17,
            Right = Sea.CAST_RIGHT,
            ToShore = -Sea.CAST_AXIS,
            WaterY = v18,
            Textured = FX.Tier() >= 1
        }
        local v19 = p34.Seed or 1.8E+09

        local function v20() -- line: 312
            -- upvalues: v15 (copy), clone (copy), t8 (copy), v19 (copy), Rig (copy), FX (copy), Show (copy)
            t8.RestRoot = clone.PrimaryPart.CFrame
            t8.Rig = Rig.Build(clone)
            t8.CFrames = table.create(t8.Rig.Count)
            t8.Sim = Rig.NewSim()
            t8.FX = FX.Build(t8)
            Show.Prepare(t8, v15, v19, v19 + 300, 0)
            Rig.Pose(t8, (Show.PoseAt(t8, 0, 0.016666666666666666)))
        end

        local ok, result = pcall(v20)

        if ok then
            v15.View = t8
            clone.Parent = Folder

            local t9 = {
                View = t8
            }
            local v21 = false
            local v22 = false

            function t9.Step(p43, p44) -- line: 334
                -- upvalues: v15 (copy), t8 (copy), v21 (ref), v22 (ref), Show (copy)
                if v21 or v22 then
                    return
                end

                t8.Clock = p43

                local Step = Show.Step
                local v23 = math.clamp(p44, 0, 0.1)
                local ok, result = pcall(Step, t8, v15, p43, v23)

                if not ok then
                    warn(string.format("[JackEvent] present step: %s", (tostring(result))))
                    v21 = true
                end
            end

            function t9.Destroy() -- line: 345
                -- upvalues: v15 (copy), Folder (copy), t8 (copy), v22 (ref), FX (copy)
                if v22 then
                    return
                end

                v22 = true
                v15:Fade(t8.MusicBox, 0.3)
                t8.MusicBox = nil
                v15:Bed(t8, false)

                local Release = FX.Release

                pcall(Release, t8, true)
                Folder:Destroy()
                v15:GradeOut()
            end

            return t9
        end

        warn(string.format("[JackEvent] present failed: %s", (tostring(result))))

        if t8.FX then
            t8.FX.Folder:Destroy()
        end

        clone:Destroy()
        Folder:Destroy()
    end

    return nil
end

function t1.Remove(p45, p46, p47) -- line: 360
    -- upvalues: FX (copy), Encounter (copy)
    if p45.View == p46 then
        p45.View = false
    end

    Encounter.Dispose(p45, p46)
    p45:Fade(p46.MusicBox, 0.3)
    p46.MusicBox = nil
    p45:Bed(p46, false)
    FX.Release(p46, p47)
    p46.Folder:Destroy()
    p45:GradeOut()
end

function t1.ForcedCast(p48) -- line: 373
    -- upvalues: Encounter (copy)
    local _, _, v24 = Encounter.BossFish(p48)

    return v24 and v24.ThrowId
end

function t1.NotifyElsewhere(p49) -- line: 378
    -- upvalues: WorldsConfig (copy)
    local v25 = p49:Entry()
    local Utils = p49.Utils

    if v25 and v25.World and Utils and Utils.Messaging.Message then
        local v26 = WorldsConfig.DisplayNameOf(v25.World)

        if not v26 then
            v26 = tostring(v25.World)
        end

        Utils.Messaging.Message({
            Duration = 6,
            Text = string.format("<font color=\"%s\">%s</font> rose in %s!", v25.Color, v25.DisplayName, v26)
        })
    end
end

function t1.Banner(p50) -- line: 391
    local v27 = p50:Entry()
    local v28 = p50.Controllers and p50.Controllers.Hud.MapNotifications

    if v27 and v28 then
        v28:Event(v27.DisplayName, Color3.fromHex(v27.Color))
    end
end

function t1.Busy(p51) -- line: 399
    -- upvalues: GuiService (copy), HideAll (copy), Dialog (copy)
    local Controllers = p51.Controllers
    local v29, v30

    if Controllers then
        v29 = Controllers.Cutscene
        v30 = Controllers.ThrowCinematic
        Controllers = Controllers.Fishing
    else
        v30 = Controllers
        v29 = Controllers
    end

    local v31 = Controllers and Controllers.AutoFishing

    if not v29 or v29:IsBusy() or v30 and v30.Active or HideAll.IsPushed() then
        return true
    end

    local v32 = if Controllers then Controllers.Charging == true else nil

    if Controllers and v32 or v31 and v31.On == true or Dialog.AnyActive() or GuiService.MenuIsOpen then
        return true
    end

    local v33 = p51.UI and p51.UI.Manager
    local v34 = v33 and v33.Opened
    local v35, v36

    if v34 ~= nil then
        if v34.Frames ~= nil then
            if #v34.Frames > 0 then
                v35 = true
                v36 = true
            else
                v36 = false
            end
        else
            v36 = false
        end
    else
        v35 = false
        v36 = true
    end

    if not v36 then
        v35 = v34.Windows ~= nil and #v34.Windows > 0
    end

    return v35
end

function t1.TryScene(p52, p53) -- line: 419
    if p52:Busy() or os.clock() - p52.BusyAt < 4 then
        return
    end

    local Cutscene = p52.Controllers.Cutscene
    local v37 = p52.PlayerData:Get()

    if v37 and not ((v37.Tutorial or 0) < 100) and (type(v37.BossScenes) ~= "table" or not v37.BossScenes.JackOLure) then
        task.spawn(function() -- line: 431
            -- upvalues: p52 (copy), p53 (copy), Cutscene (copy)
            if Cutscene:PlayScene("JackRise", {
                Jack = p52,
                View = p53
            }) then
                p52.Events.Client("BossScene"):Fire(true, "Seen", "JackOLure")
            end
        end)
    end
end

function t1.Step(p54, p55) -- line: 438
    -- upvalues: Exact (copy), FX (copy), Show (copy), Encounter (copy)
    local View = p54.View

    if not View then
        return
    end

    local v38 = Exact() - View.StartedAt

    View.Clock = v38

    local v39 = Encounter.Watch(p54, View)

    if View.Mode == "Done" then
        p54:Remove(View, true)
    elseif View.Mode == "Encounter" then
        Encounter.Step(p54, View, p55, v39)
    elseif View.Mode ~= "Gone" and not View.Forced then
        if View.Textured and FX.Tier() < 1 then
            View.Textured = false

            for _, v40 in ipairs(View.Rig.Pieces) do
                for _, v41 in ipairs(v40.Textures) do
                    v41:Destroy()
                end

                table.clear(v40.Textures)
            end
        end

        local CurrentCamera = workspace.CurrentCamera

        if not (CurrentCamera and (CurrentCamera.CFrame.Position - View.Post).Magnitude > 5000) and Show.Step(View, p54, v38, (math.min(p55, 0.1))) then
            p54:Remove(View)
        end
    end
end

function t1.Check(p56) -- line: 475
    -- upvalues: Exact (copy), BossEventConfig (copy), Show (copy), Encounter (copy)
    if p56:Busy() then
        p56.BusyAt = os.clock()
    end

    local v42 = Exact()
    local JackOLure = BossEventConfig.DrawnHere("JackOLure")

    if JackOLure == nil then
        return
    end

    local v43 = BossEventConfig.IsActive("JackOLure", v42)
    local v44 = BossEventConfig.EndsAt("JackOLure", v42)
    local v45 = BossEventConfig.StartedAt("JackOLure", v42)
    local v46 = v45 or "restored"
    local v47 = p56:ForcedCast()
    local View = p56.View
    local v48 = os.clock() < p56.RetryAt

    if v43 and p56.NotifiedFor ~= v46 then
        p56.NotifiedFor = v46

        if p56.Primed and not JackOLure and v45 and v42 - v45 < 20 then
            p56:NotifyElsewhere()
        end
    end

    if not (JackOLure or v47 or View and View.Forced) then
        if View then
            p56:Remove(View, true)
        end

        p56.Unseen = v43
    else
        if View and View.Forced and not (View.Cast or View.Mode == "Encounter" or View.Mode == "Gone") then
            p56:Remove(View, true)
            View = nil
        end

        if v43 and JackOLure then
            local v49 = v45 or (v44 or v42) - 300
            local v50, v51

            if View then
                if View.Forced then
                    v51 = false
                elseif View.RunKey == v46 then
                    v50 = View
                    v51 = true
                else
                    v51 = false
                end
            else
                v50 = View
                v51 = true
            end

            if not v51 then
                if View.Mode == "Encounter" or View.Mode == "Gone" then
                    v50 = View
                else
                    v50 = nil
                    p56:Remove(View, true)
                end
            end

            if not v50 and not v48 then
                local v52 = v42 - v49

                v50 = p56:Spawn(v49, v44, v52, false)

                if v50 then
                    v50.RunKey = v46

                    if p56.Primed and not p56.Unseen and v45 ~= nil and v52 < 3 then
                        p56:Banner()

                        if v52 < 0.8 then
                            p56:TryScene(v50)
                        end
                    end
                end

                p56.Unseen = false
            end

            if v50 and v44 and not v50.Leave then
                v50.LeaveAt = v44 - Show.LeaveSpec.Done - v50.StartedAt
            end
        elseif View and not View.Forced then
            if View.Mode == "Done" then
                if View.Mode ~= "Encounter" and View.Mode ~= "Gone" then
                    p56:Remove(View, true)
                end
            elseif View.Mode == "Show" and not View.Leave then
                View.LeaveAt = math.min(View.LeaveAt or 1e999, v42 - View.StartedAt)
            end
        end

        if v47 and not p56.View and not v48 then
            local v56 = p56:Spawn(v42 - 300, nil, 300, true)

            if v56 then
                v56.RunKey = false
            end
        end
    end

    p56.Primed = true
    Encounter.Watchdog(p56)
end

function t1.Init(p57) -- line: 558
    -- upvalues: RunService (copy)
    p57:PreloadWhenDue("JackOLure", function() -- line: 559
        -- upvalues: p57 (copy)
        return p57:Prefab()
    end)
    RunService.Heartbeat:Connect(function(p58) -- line: 563
        -- upvalues: p57 (copy)
        local View = p57.View

        if not View then
            return
        end

        local Step = p57.Step
        local ok, result = pcall(Step, p57, p58)

        if ok then
            return
        end

        warn(string.format("[JackEvent] stopped: %s", (tostring(result))))

        if p57.View == View then
            p57:Remove(View, true)
        end

        p57.RetryAt = os.clock() + 15
    end)
    task.spawn(function() -- line: 578
        -- upvalues: p57 (copy)
        while true do
            local Check = p57.Check
            local ok, result = pcall(Check, p57)

            if not ok then
                warn(string.format("[JackEvent] check failed: %s", (tostring(result))))
            end

            task.wait(0.5)
        end
    end)
end

return t1
