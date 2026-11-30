-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local t1 = {}
local t2 = {
    Update9 = { "World 4" },
    Update10 = { "Pond", "World 4", "World_4_Volcano" },
    Update11 = { "World 2", "Pond" },
    Update12 = { "Pond", "World 3" },
    Update13 = { "World 5" },
    Update14 = { "World 5", "IceFishing", "World_5_Jungle" },
    Update15 = { "World 1", "World 2", "IceFishing" },
    Update16 = { "World 1" },
    Trailer = { "World 2", "World 3", "World 4" }
}
local t3 = {
    Update9 = "UpdateLog",
    Update10 = "UpdateLog",
    Update11 = "UpdateLog",
    Update12 = "UpdateLog",
    Update13 = "UpdateLog",
    Update14 = "UpdateLog",
    Update15 = "UpdateLog",
    Update16 = "UpdateLog"
}
local t4 = {
    Pond = true
}
local t5 = {
    Halloween = "HalloweenTravel"
}

local function settleJoints(p1) -- line: 70
    local HumanoidRootPart = p1:FindFirstChild("HumanoidRootPart")

    if not (HumanoidRootPart and HumanoidRootPart:IsA("BasePart")) then
        return
    end

    local t6 = {}

    for _, descendant in ipairs(p1:GetDescendants()) do
        if descendant:IsA("AnimationConstraint") and descendant.Attachment0 and descendant.Attachment1 then
            local Attachment0, Attachment1 = descendant.Attachment0, descendant.Attachment1

            table.insert(t6, {
                Attachment0.Parent,
                Attachment1.Parent,
                Attachment0.CFrame * Attachment1.CFrame:Inverse()
            })
        elseif descendant:IsA("Motor6D") and descendant.Part0 and descendant.Part1 then
            table.insert(t6, {
                descendant.Part0,
                descendant.Part1,
                descendant.C0 * descendant.C1:Inverse()
            })
        end
    end

    local t9 = {
        [HumanoidRootPart] = true
    }
    local v1 = true

    while v1 do
        v1 = false

        for _, v2 in ipairs(t6) do
            local v3 = v2[1]
            local v4 = v2[2]
            local v5 = v2[3]

            if t9[v3] and not t9[v4] and v4:IsA("BasePart") then
                v4.CFrame = v3.CFrame * v5
                v1 = true
                t9[v4] = true
            end
        end
    end
end

function t1.GetAvatarModel(p2, p3) -- line: 99
    -- upvalues: Players (copy), settleJoints (copy)
    if not p2.AvatarTemplate then
        local function v6() -- line: 101
            -- upvalues: Players (copy)
            return Players:CreateHumanoidModelFromUserIdAsync((math.max(1, Players.LocalPlayer.UserId)))
        end

        local ok, result = pcall(v6)

        if not ok or not result then
            return nil
        end

        settleJoints(result)
        p2.AvatarTemplate = result
    end

    local Humanoid = p2.AvatarTemplate:FindFirstChildOfClass("Humanoid")

    if not p3 or Humanoid and Humanoid.RigType == Enum.HumanoidRigType.R15 then
        return p2.AvatarTemplate:Clone()
    end

    if not p2.AvatarTemplateR15 and Humanoid then
        local function v7() -- line: 117
            -- upvalues: Humanoid (copy), Players (copy)
            return Players:CreateHumanoidModelFromDescription(Humanoid:GetAppliedDescription(), Enum.HumanoidRigType.R15)
        end

        local ok, result = pcall(v7)

        if not ok or not result then
            warn("cutscene_r15_rebuild_failed")
        else
            settleJoints(result)
            p2.AvatarTemplateR15 = result
        end
    end

    return p2.AvatarTemplateR15 and p2.AvatarTemplateR15:Clone() or nil
end

function t1.IsQuick(p4, p5) -- line: 134
    -- upvalues: t4 (copy)
    local WorldsConfig = p4.Config.WorldsConfig
    local World = (p4.PlayerData:Get() or {}).World

    if t4[p5] or WorldsConfig.ParentOf(p5) or WorldsConfig.ParentOf(World) then
        return true
    end

    for v8 in pairs(t4) do
        local v9 = p4.Config.WorldsConfig.Get(v8)

        if v9 and World == v9.UIName then
            return true
        end
    end

    return false
end

function t1.HidePrompts(p6) -- line: 150
    p6.Modules.Interaction.Dialog.CloseAll()

    if not p6.PromptsHidden then
        p6.PromptsHidden = true
        p6.Modules.Interaction.Proximity.Hide()
    end
end

function t1.ShowPrompts(p7) -- line: 159
    if p7.PromptsHidden then
        p7.PromptsHidden = false
        p7.Modules.Interaction.Proximity.Show()
    end
end

function t1.Travel(p8, p9) -- line: 167
    local t10 = {}

    p8.Token = t10
    p8.World = p9
    p8:HidePrompts()
    task.spawn(function() -- line: 173
        -- upvalues: p8 (copy), p9 (copy), t10 (copy)
        local Iris = p8.Modules.UI.Iris

        Iris:In()

        if p8.Token ~= t10 then
            return
        end

        p8.Controllers.Map:EnsureWorld(p9)

        if p8.Token ~= t10 then
            return
        end

        p8.Controllers.Map:SpawnInWorld()
        task.wait(0.15)

        if p8.Token == t10 then
            p8.Token = nil
            p8.World = nil
            p8:ShowPrompts()
            Iris:Out()
            p8:Arrive(p9)
        end
    end)
end

function t1.Play(p10, p11) -- line: 196
    -- upvalues: t5 (copy)
    local v10 = p10.PlayerData:Get() or {}
    local Settings = v10.Settings
    local v11 = (v10.UnlockedWorlds or {})[p11]
    local v12 = t5[p11]
    local v13 = p10.Config.WorldsConfig.Get(p11)

    p10.NewWorld = if not v11 and v13 and not v13.SubWorldOf and not v13.NoFishing then p11 else nil

    if v11 or not v12 and p10:IsQuick(p11) or Settings and Settings.TeleportCutscene == false then
        p10:Travel(p11)

        return
    end

    p10.World = p11
    p10:HidePrompts()

    if not p10.Playing then
        p10.Playing = true
        p10.Token = {}
        task.spawn(function() -- line: 216
            -- upvalues: p10 (copy), p11 (copy), v12 (copy)
            local Iris = p10.Modules.UI.Iris

            Iris:In()

            if not p10.Sub.Director.Play(script.Scenes, v12 or "BoatTravel", {
                World = p11,
                Iris = Iris,
                Teleport = p10.Sub.Teleport
            }) then
                Iris:In()
            end

            p10:Finish()
        end)
    end
end

function t1.Redirect(p12, p13) -- line: 232
    if p12.Playing then
        p12.World = p13
    else
        p12:Travel(p13)
    end
end

function t1.Finish(p14) -- line: 240
    local World = p14.World

    p14.Controllers.Map:EnsureWorld(World)

    if p14.World == World then
        p14.Controllers.Map:SpawnInWorld()
    end

    task.wait(0.15)

    if p14.World ~= World then
        World = p14.World

        if World ~= nil then
            p14.Controllers.Map:EnsureWorld(World)
            p14.Controllers.Map:SpawnInWorld()
        end
    end

    p14.Playing = false
    p14.Token = nil
    p14.World = nil
    p14:ShowPrompts()
    p14.Modules.UI.Iris:Out()
    p14:Arrive(World)
end

function t1.Arrive(p15, p16) -- line: 262
    local P06 = p15.Config.PolishConfig.P06
    local v15 = p15.PlayerData:Get()
    local Enabled = P06.Enabled
    local v16, v17

    if Enabled then
        if p15.NewWorld ~= p16 or v15 == nil then
            v17 = false
        else
            v16 = v15.UnlockedWorlds or {}
            v17 = v16[p16] == true
        end
    else
        v17 = Enabled
    end

    p15.NewWorld = nil

    if not v17 or p15:StoryPending(p16) then
        p15.Modules.Sound.Play("Sticky_Melody")

        if not p15:StartStory(p16) then
            p15.Controllers.Hud.MapNotifications:Location(p16)
        end
    else
        p15.Modules.Sound.Play(P06.Sting)
        p15.Controllers.Hud.MapNotifications:Location(p16, true)
    end
end

function t1.PreviewTravel(p17, p18, p19) -- line: 278
    -- upvalues: t5 (copy)
    if p17.Playing then
        return false
    end

    p17.Playing = true
    p17.World = p18

    local Iris = p17.Modules.UI.Iris

    Iris:In()

    local v18 = p17.Sub.Director.Play(script.Scenes, t5[p18] or "BoatTravel", {
        World = p18,
        Short = p19 == true,
        Iris = Iris,
        Teleport = p17.Sub.Teleport
    })

    p17.Playing = false
    p17.World = nil
    Iris:Out()

    return v18
end

function t1.StoryPending(p20, p21) -- line: 298
    local v19 = p20.PlayerData:Get()
    local KeyFromUIName, v20

    if v19 and not v19.HalloweenStory then
        KeyFromUIName = p20.Config.WorldsConfig.KeyFromUIName
        v20 = p21 or v19.World or ""

        return KeyFromUIName(v20) == "Halloween"
    end

    return false
end

function t1.StoryArgs(p22, p23) -- line: 306
    local EventGearConfig = p22.Config.EventGearConfig
    local Items = p22.Content.Item.Rod.Items
    local v21 = type(p23.GearRods) == "table" and p23.GearRods[EventGearConfig.Home] or EventGearConfig.BestOwned(p23, nil) or "Wooden Rod"
    local t11 = {}

    for v22 in pairs(p23.Rods or {}) do
        local v23 = Items[v22]

        if v23 and v22 ~= v21 and not EventGearConfig.SetOf(v22) then
            table.insert(t11, {
                Name = v22,
                Order = v23.LayoutOrder or 0
            })
        end
    end

    table.sort(t11, function(p24, p25) -- line: 317
        return p24.Order > p25.Order
    end)

    local t13 = {}

    for i = 1, math.min(#t11, 3) do
        table.insert(t13, t11[i].Name)
    end

    local t14 = {}

    for v25, v26 in pairs(p23.ActiveBaits or {}) do
        if type(v26) == "number" and v26 > 0 and not EventGearConfig.SetOf(v25) then
            t14[v25] = true
        end
    end

    for _, v27 in pairs(p23.Inventory or {}) do
        if type(v27) == "table" and v27.Type == "Bait" and not EventGearConfig.SetOf(v27.Name) then
            t14[v27.Name] = true
        end
    end

    for v28 in pairs(t14) do
        if #t13 >= 5 then
            break
        end

        table.insert(t13, v28)
    end

    if #t13 == 0 then
        table.insert(t13, "Classic Bait")
    end

    local StarterRod = EventGearConfig.Worlds.Halloween.StarterRod
    local v29 = Items[StarterRod]
    local t15 = {
        HomeRod = v21,
        Gear = t13,
        StarterRod = StarterRod
    }
    local UIName = if v29 then v29.UIName else nil

    t15.StarterName = if v29 and UIName then UIName else StarterRod

    return t15
end

function t1.StartStory(p26, p27) -- line: 349
    if p26.StoryRunning or not p26:StoryPending(p27) then
        return false
    end

    p26.StoryRunning = true
    task.spawn(function() -- line: 354
        -- upvalues: p26 (copy)
        task.wait(0.35)

        local v30 = p26.PlayerData:Get()

        if v30 and p26:StoryPending(nil) and not p26:IsBusy() and p26:PlayScene("HalloweenStory", p26:StoryArgs(v30)) then
            p26.Events.Client("HorsemanQuest"):Fire(true, "IntroDone")
        end

        p26.StoryRunning = false
    end)

    return true
end

function t1.StoryOnJoin(p28) -- line: 365
    -- upvalues: Players (copy), HideAll (copy)
    local v31 = os.clock() + 120

    while true do
        if os.clock() < v31 then
            if p28.PlayerData:Get() and not HideAll.IsPushed() and not p28:IsBusy() and Players.LocalPlayer.Character then
                task.wait(2)

                if not HideAll.IsPushed() and not p28:IsBusy() then
                    break
                end
            end

            task.wait(0.5)
            continue
        end

        return
    end

    p28:StartStory(nil)
end

function t1.FetchWorlds(p29, p30) -- line: 380
    -- upvalues: t2 (copy)
    for _, v32 in ipairs(t2[p30] or {}) do
        p29.Controllers.Islands:FetchWorld(v32)
    end
end

function t1.PlayScene(p31, p32, p33) -- line: 386
    -- upvalues: t3 (copy)
    if p31.Playing then
        return false
    end

    p31:FetchWorlds(p32)

    if p31.Playing then
        return false
    end

    local v33 = p31.Sub.Director.Play(script.Scenes, p32, p33)
    local v34 = t3[p32]

    if v33 and v34 and not p31.Sub.Director.LastSkipped then
        task.spawn(function() -- line: 397
            -- upvalues: p31 (copy), v34 (copy)
            local v35 = os.clock() + 10

            while p31.Sub.Director.Playing and os.clock() < v35 do
                task.wait()
            end

            task.wait(0.4)

            if not p31:IsBusy() then
                p31.UI:Open(v34)
            end
        end)
    end

    return v33
end

function t1.IsBusy(p34) -- line: 411
    local Sub = rawget(p34, "Sub")

    if not Sub or p34.Playing == true or Sub.Director.Playing == true then
        return true
    end

    return p34.PremiereToken ~= nil
end

function t1.Premiere(p35, p36, p37) -- line: 419
    -- upvalues: Exact (copy), HideAll (copy)
    if p35.PremiereToken then
        return
    end

    local v36 = script.Scenes:FindFirstChild(p36)

    if not (v36 and v36:IsA("ModuleScript")) then
        warn(string.format("[Cutscene] no premiere scene named %s", (tostring(p36))))
    elseif not HideAll.IsPushed() and not (((p35.PlayerData:Get() or {}).Tutorial or -1) < 100) then
        local t16 = {}

        p35.PremiereToken = t16

        local function busy() -- line: 434
            -- upvalues: p35 (copy), HideAll (copy)
            return p35.Playing or p35.Sub.Director.Playing or p35.Controllers.ThrowCinematic.Active or HideAll.IsPushed()
        end

        local function inScene() -- line: 437
            -- upvalues: p35 (copy)
            if p35.Playing == true then
                return true
            end

            return p35.Sub.Director.Playing == true
        end

        task.spawn(function() -- line: 440
            -- upvalues: p35 (copy), p36 (copy), p37 (copy), v36 (copy), t16 (copy), Exact (copy), HideAll (copy)
            local v37

            local function v38() -- line: 443
                -- upvalues: v37 (ref), p35 (copy), p36 (copy), p37 (copy), v36 (copy), t16 (copy), Exact (copy), HideAll (copy)
                p35:FetchWorlds(p36)

                local Prepare = v36:FindFirstChild("Prepare")

                if Prepare and Prepare:IsA("ModuleScript") then
                    v37 = require(Prepare)(p35)
                end

                while Exact() < p37 do
                    task.wait()
                end

                local v39 = os.clock() + 90
                local v40 = os.clock() + 360

                while (p35.Playing or p35.Sub.Director.Playing or p35.Controllers.ThrowCinematic.Active or HideAll.IsPushed()) and os.clock() < v39 do
                    if (p35.Playing == true or p35.Sub.Director.Playing == true) and os.clock() < v40 then
                        v39 = os.clock() + 90
                    end

                    task.wait(0.1)
                end

                if p35.PremiereToken == t16 then
                    p35.PremiereToken = nil
                end

                if not (p35.Playing or p35.Sub.Director.Playing or p35.Controllers.ThrowCinematic.Active or HideAll.IsPushed()) then
                    p35:PlayScene(p36, {
                        Prepared = v37
                    })
                end
            end

            local ok, result = pcall(v38)

            if p35.PremiereToken == t16 then
                p35.PremiereToken = nil
            end

            if v37 and v37.Destroy then
                v37:Destroy()
            end

            if not ok then
                warn(string.format("[Cutscene] premiere %s failed: %s", p36, (tostring(result))))
            end
        end)
    end
end

function t1.PlayCrownSummon(p38, p39, p40) -- line: 480
    local BossEvent = rawget(p38.Controllers.Map, "BossEvent")

    if BossEvent then
        if p38.Config.WorldsConfig.KeyFromUIName((p38.PlayerData:Get() or {}).World) == "World 1" then
            BossEvent:Hold(p39, 40)

            local v41 = p38.SeenCrowns[p39] == true

            p38.SeenCrowns[p39] = true

            local v42 = p38:PlayScene("CrownSummon", {
                Boss = p39,
                Summoner = p40 == true,
                Short = v41,
                BossEvent = BossEvent
            })

            BossEvent:Release(p39)

            return v42
        end

        BossEvent:Release(p39)
    end

    return false
end

function t1.FirstJoin(p41) -- line: 504
    -- upvalues: Players (copy), RunService (copy)
    local LocalPlayer = Players.LocalPlayer
    local FirstJoin = p41.Config.CutsceneConfig.FirstJoin
    local v43 = os.clock() + 5

    while not p41.PlayerData:Get() and os.clock() < v43 do
        task.wait()
    end

    local v44 = p41.PlayerData:Get() or {}
    local v45 = FirstJoin.ForceInStudio and RunService:IsStudio()
    local v46 = v44.Tutorial == -1
    local Enabled = FirstJoin.Enabled
    local v47, v48

    if Enabled then
        if v45 then
            v48 = false
        elseif v46 then
            local v49 = p41:AwaitVariant(LocalPlayer)

            if v49 then
                v48 = false
            else
                v47 = v49
                v48 = true
            end
        else
            v47 = v46
            v48 = true
        end
    else
        v47 = Enabled
        v48 = true
    end

    if not v48 then
        v47 = LocalPlayer:GetAttribute("LoadingScreenSkipped") == nil and LocalPlayer:GetAttribute("LoadingScreenExit") == nil
    end

    LocalPlayer:SetAttribute("JoinCutscene", v47 == true)

    if not v47 then
        return
    end

    local v50 = os.clock() + 30

    while LocalPlayer:GetAttribute("LoadingScreenExit") == nil and os.clock() < v50 do
        task.wait()
    end

    p41:PlayScene("FirstJoin", {
        HandOff = function() -- HandOff | line: 529
            -- upvalues: LocalPlayer (copy)
            LocalPlayer:SetAttribute("JoinCutsceneHandOff", true)
        end
    })
    LocalPlayer:SetAttribute("JoinCutsceneHandOff", true)
end

function t1.AwaitVariant(_, p43) -- line: 537
    local v51 = os.clock() + 5

    while p43:GetAttribute("JoinCutsceneVariant") == nil and os.clock() < v51 do
        task.wait()
    end

    return p43:GetAttribute("JoinCutsceneVariant") == true
end

function t1.WatchStreakHold(p44) -- line: 545
    local StreakHold = p44.Events.Client("StreakHold")
    local v52 = "none"

    while true do
        local v53 = if p44.Sub.Director.Playing == true then "scene" elseif p44.PremiereToken == nil then "none" else "lead"

        if v53 ~= v52 then
            v52 = v53
            StreakHold:Fire(true, v53 ~= "none")
        end

        task.wait(0.25)
    end
end

function t1.BindSceneButton(p45) -- line: 559
    -- upvalues: Players (copy)
    local v54 = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("HUD", 30)
    local v55 = v54 and v54:WaitForChild("Left", 10)
    local v56 = v55 and v55:WaitForChild("Animation", 10)

    if v56 and v56:IsA("GuiButton") then
        v56.Activated:Connect(function() -- line: 567
            -- upvalues: p45 (copy)
            p45:PlayScene("LeviathanCatch")
        end)
    end
end

function t1.Init(p46) -- line: 572
    p46.SeenCrowns = {}
    p46.Sub = {}

    for _, child in ipairs(script:GetChildren()) do
        if child:IsA("ModuleScript") then
            local v57 = require(child)

            v57.Cutscene = p46
            setmetatable(v57, {
                __index = p46
            })
            p46.Sub[child.Name] = v57
        end
    end

    for _, v58 in pairs(p46.Sub) do
        if rawget(v58, "Init") then
            v58:Init()
        end
    end

    task.spawn(function() -- line: 589
        -- upvalues: p46 (copy)
        local AvatarModel = p46:GetAvatarModel()

        if AvatarModel then
            AvatarModel:Destroy()
        end
    end)
    task.spawn(function() -- line: 595
        -- upvalues: p46 (copy)
        p46:BindSceneButton()
    end)
    task.spawn(function() -- line: 598
        -- upvalues: p46 (copy)
        p46:FirstJoin()
    end)
    task.spawn(function() -- line: 601
        -- upvalues: p46 (copy)
        p46:WatchStreakHold()
    end)
    task.spawn(function() -- line: 604
        -- upvalues: p46 (copy)
        p46:StoryOnJoin()
    end)
end

return t1
