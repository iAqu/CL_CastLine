-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {
    ParticleEmitter = true,
    Trail = true,
    Beam = true,
    Fire = true,
    Smoke = true,
    Sparkles = true
}
local t2 = {
    WorldReadyCallbacks = {},
    WorldChangedCallbacks = {},
    States = {},
    Known = {},
    KnownPond = {},
    KnownVanished = {},
    Pending = {},
    PondsChangedCallbacks = {},
    ShownCallbacks = {},
    PondReplicas = {},
    EnsureRequest = 0,
    OnWorldReady = function(p1, p2) -- OnWorldReady | line: 45
        table.insert(p1.WorldReadyCallbacks, p2)

        local v1 = p1.Modules.World.WorldFolder.Get()

        if v1 then
            task.spawn(p2, v1)
        end
    end,
    FireWorldReady = function(p3, p4) -- FireWorldReady | line: 53
        for _, v2 in ipairs(p3.WorldReadyCallbacks) do
            task.spawn(v2, p4)
        end
    end,
    WorldOf = function(p5, p6) -- WorldOf | line: 59
        local Replica = rawget(p5, "Replica")

        return if Replica then Replica.Data.Worlds[tostring(p6.UserId)] else nil
    end
}

function t2.PondOf(_, p8) -- line: 67
    -- upvalues: t2 (copy)
    local Replica = rawget(t2, "Replica")

    return if Replica then Replica.Data.PondOf[tostring(p8.UserId)] else nil
end

function t2.CurrentPond(p9) -- line: 75
    -- upvalues: Players (copy)
    return p9:PondOf(Players.LocalPlayer)
end

function t2.AtHome(p10) -- line: 79
    -- upvalues: Players (copy)
    local v3 = p10:CurrentPond()

    if v3 == nil then
        return true
    end

    return v3 == Players.LocalPlayer.UserId
end

function t2.PondData(_, p12) -- line: 84
    -- upvalues: t2 (copy)
    local v4 = t2.PondReplicas[tostring(p12)]

    return v4 and v4.Data
end

function t2.HasPond(_, p14) -- line: 89
    -- upvalues: t2 (copy)
    local Replica = rawget(t2, "Replica")

    return Replica ~= nil and Replica.Data.HasPond[tostring(p14)] == true
end

function t2.ViewedPond(p15) -- line: 94
    if p15:AtHome() then
        local v5 = p15.PlayerData:Get()

        return v5 and v5.Pond
    end

    local v6 = p15:PondData(p15:CurrentPond())
    local v7 = v6 and v6.Data
    local v8 = v7 and v7.Stats

    return if v8 then {
        Fish = v7.Fishes or {},
        Fed = v8.Fed or {},
        Stock = v8.Stock or 0,
        LastTick = v8.LastTick,
        Level = v8.Level or 1,
        PendingIncome = v8.PendingIncome or 0,
        PetBonus = v8.PetBonus or 0
    } else nil
end

function t2.OnPondsChanged(_, p17) -- line: 116
    -- upvalues: t2 (copy)
    table.insert(t2.PondsChangedCallbacks, p17)

    if rawget(t2, "Replica") then
        task.spawn(p17)
    end

    return {
        Disconnect = function() -- Disconnect | line: 122
            -- upvalues: p17 (copy), t2 (copy)
            local v9 = table.find(t2.PondsChangedCallbacks, p17)

            if v9 then
                table.remove(t2.PondsChangedCallbacks, v9)
            end
        end
    }
end

function t2.OnShown(_, p19) -- line: 131
    -- upvalues: t2 (copy)
    table.insert(t2.ShownCallbacks, p19)

    return {
        Disconnect = function() -- Disconnect | line: 134
            -- upvalues: p19 (copy), t2 (copy)
            local v10 = table.find(t2.ShownCallbacks, p19)

            if v10 then
                table.remove(t2.ShownCallbacks, v10)
            end
        end
    }
end

function t2.ReadyCharacter(_, p21) -- line: 143
    local Character = p21.Character

    return if Character and Character.Parent == workspace and Character:FindFirstChild("HumanoidRootPart") then Character else nil
end

function t2.OnWorldChanged(p22, p23) -- line: 151
    -- upvalues: Players (copy)
    local t6 = {
        Callback = p23
    }

    table.insert(p22.WorldChangedCallbacks, t6)

    for _, player in ipairs(Players:GetPlayers()) do
        local v11 = p22:WorldOf(player)
        local v12 = p22:ReadyCharacter(player)

        if v11 and v12 and not p22.Pending[player] then
            task.spawn(p23, player, v11, nil, v12)
        end
    end

    return {
        Disconnect = function() -- Disconnect | line: 162
            -- upvalues: p22 (copy), t6 (copy)
            local v13 = table.find(p22.WorldChangedCallbacks, t6)

            if v13 then
                table.remove(p22.WorldChangedCallbacks, v13)
            end
        end
    }
end

function t2.FireWorldChanged(p24, p25, p26, p27, p28) -- line: 171
    for _, v14 in ipairs(p24.WorldChangedCallbacks) do
        task.spawn(v14.Callback, p25, p26, p27, p28)
    end
end

function t2.Announce(p29, p30, p31, p32) -- line: 177
    local v15 = p29:ReadyCharacter(p30)

    if v15 then
        p29.Pending[p30] = nil
        p29:FireWorldChanged(p30, p31, p32, v15)
    else
        local v16 = p29.Pending[p30]

        if v16 then
            v16.New = p31
        else
            p29.Pending[p30] = {
                New = p31,
                Old = p32
            }
            p29:FlushWhenReady(p30)
        end
    end
end

function t2.FlushWhenReady(p33, p34) -- line: 194
    local v17 = p33.Pending[p34]

    if v17 then
        local Character = p34.Character

        if Character then
            task.spawn(function() -- line: 204
                -- upvalues: p33 (copy), p34 (copy), v17 (copy), Character (copy)
                Character:WaitForChild("HumanoidRootPart", 10)

                if p33.Pending[p34] == v17 and p34.Character == Character and p33:ReadyCharacter(p34) then
                    p33.Pending[p34] = nil
                    p33:FireWorldChanged(p34, v17.New, v17.Old, Character)
                end
            end)
        end
    end
end

function t2.ResolveKey(p35, p36) -- line: 217
    if p36 and p35.Config.WorldsConfig.Get(p36) then
        return p36
    end

    local v18 = p35.PlayerData:Get()

    return p35.Config.WorldsConfig.KeyFromUIName(v18 and v18.World or "") or "World 1"
end

function t2.Tag(_, p38) -- line: 225
    -- upvalues: t2 (copy)
    local Interactable = p38:FindFirstChild("Interactable")

    if Interactable then
        for _, child in ipairs(Interactable:GetChildren()) do
            if not child:GetAttribute("NoTag") then
                local SubIslandsMisc = rawget(t2, "SubIslandsMisc")

                if not SubIslandsMisc or not SubIslandsMisc:IsEntrance(child) then
                    if child:IsA("Model") then
                        child:AddTag(child.Name)
                    elseif child:IsA("BasePart") then
                        child:AddTag("Touch_UI")
                    end
                end
            end
        end
    end
end

function t2.Ensure(p39, p40) -- line: 247
    -- upvalues: t2 (copy)
    local World = workspace:FindFirstChild("World")

    if not World then
        return
    end

    local v19 = p39:ResolveKey(p40)

    t2.EnsureRequest += 1

    local EnsureRequest = t2.EnsureRequest
    local v20 = World:FindFirstChild(v19)

    if v20 then
        p39:Tag(v20)
        p39:FireWorldReady(v20)
    else
        local Worlds = p39.Modules.World.PrefabFolder.Get("Worlds")

        if Worlds then
            local Iris = p39.Modules.UI.Iris

            Iris:Loading(true)

            local v21 = p39:FetchWorld(v19)

            Iris:Loading(false)

            if v21 then
                if t2.EnsureRequest == EnsureRequest then
                    for _, child in ipairs(World:GetChildren()) do
                        p39.Modules.World.WorldFolder.Empty(child)
                        child.Parent = p39.Modules.World.WorldFolder.ShelfFor(child.Name) or Worlds
                    end

                    p39.Modules.World.WorldFolder.Fill(v21)
                    v21.Parent = World
                    p39:RefreshExpiry()
                    p39:Tag(v21)
                    p39:FireWorldReady(v21)
                end
            else
                warn("world_prefab_missing:", v19)

                if t2.EnsureRequest == EnsureRequest then
                    p39:ReturnToLive()
                end
            end
        end
    end
end

function t2.FetchWorld(p41, p42) -- line: 293
    local v22 = p41.Modules.World.WorldFolder.ForKey(p42)

    if not v22 then
        local v23 = p41.Modules.World.WorldFolder.ShelfFor(p42)

        if not v23 then
            return nil
        end

        v22 = p41.Services.Replication:GetShared(p42)

        if v22 and v22.Parent == nil then
            v22.Parent = v23
        end
    end

    p41.Services.Replication:Keep(p42)
    p41:RefreshExpiry()

    return v22
end

function t2.RefreshExpiry(p43) -- line: 310
    local World = workspace:FindFirstChild("World")

    if not World then
        return
    end

    local WorldsConfig = p43.Config.WorldsConfig
    local Replication = p43.Services.Replication
    local t8 = {}

    for _, child in ipairs(World:GetChildren()) do
        t8[child.Name] = true

        local v24 = WorldsConfig.ParentOf(child.Name)

        if v24 then
            t8[v24] = true
        end
    end

    for v25 in pairs(WorldsConfig.Worlds) do
        if t8[v25] then
            Replication:Keep(v25)
        else
            Replication:Expire(v25)
        end
    end
end

function t2.ReturnToLive(p44) -- line: 334
    -- upvalues: t2 (copy)
    local v26 = p44.Modules.World.WorldFolder.Get()

    if not v26 then
        return
    end

    local v27 = p44.Config.WorldsConfig.ParentOf(v26.Name) or v26.Name

    p44.Utils.Messaging.Notification({
        Text = "Couldn't load that world. Try again.",
        Style = "Error",
        Duration = 3
    })

    if v27 ~= v26.Name and p44.Modules.World.WorldFolder.ForKey(v27) then
        p44:Ensure(v27)
    end

    local EnsureRequest = t2.EnsureRequest

    task.delay(2.2, function() -- line: 349
        -- upvalues: p44 (copy), v27 (copy), EnsureRequest (copy), t2 (copy)
        if t2.EnsureRequest == EnsureRequest then
            p44.Events.Client("Teleport"):Fire(true, v27)
        end
    end)
end

function t2.Spawn(p45, p46) -- line: 357
    -- upvalues: Players (copy)
    local v28 = p46
    local v29 = p45.Modules.World.WorldFolder.Path({ "SpawnLocation" }, 30)

    if not (v29 and v29:IsA("BasePart")) then
        return
    end

    local LocalPlayer = Players.LocalPlayer

    p46 = p46 or LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    v28 = p46

    local v31 = p46:WaitForChild("HumanoidRootPart", 10)

    if v31 and LocalPlayer.Character == p46 then
        local Humanoid = p46:FindFirstChildOfClass("Humanoid")

        if Humanoid and Humanoid.SeatPart then
            Humanoid.Sit = false

            local v32 = os.clock() + 1

            while Humanoid.SeatPart and os.clock() < v32 do
                task.wait()
            end
        end

        local v33 = p45.Utils.Character.TeleportToPart(LocalPlayer, v29)
        local v34 = v33

        if v33 then
            task.spawn(function() -- line: 382
                -- upvalues: v28 (ref), p45 (copy), v29 (copy), LocalPlayer (copy), v31 (copy), Humanoid (copy), v34 (ref)
                for _ = 1, 6 do
                    task.wait(0.15)

                    if LocalPlayer.Character ~= v28 or not v31.Parent or not v29.Parent or Humanoid and Humanoid.MoveDirection.Magnitude > 0 then
                        return
                    end

                    if (v31.Position - v34.Position).Magnitude > 4 then
                        v34 = p45.Utils.Character.TeleportToPart(LocalPlayer, v29) or v34
                    end
                end
            end)
        end
    end
end

function t2.SpawnOnPier(p47) -- line: 398
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local Throw = p47.Modules.World.WorldFolder.Interactable("Throw")

    if not Character or not Throw then
        return false
    end

    local descendant

    for _, descendant2 in ipairs(Throw:GetDescendants()) do
        if descendant2:IsA("BasePart") and (not descendant or descendant2.Size.X * descendant2.Size.Z > descendant.Size.X * descendant.Size.Z) then
            descendant = descendant2
        end
    end

    if not descendant then
        return false
    end

    local v35 = RaycastParams.new()

    v35.FilterType = Enum.RaycastFilterType.Exclude
    v35.FilterDescendantsInstances = { Character }
    v35.CollisionGroup = "Player"
    v35.RespectCanCollide = true

    local v37 = descendant.Position + Vector3.new(0, descendant.Size.Y / 2, 0)
    local v39 = workspace:Raycast(v37, Vector3.new(0, -(descendant.Size.Y + 3), 0), v35)

    if not v39 then
        return false
    end

    Character:PivotTo(CFrame.new(v39.Position + Vector3.new(0, 3, 0)))

    return true
end

function t2.ResumeOnBoat(p48) -- line: 428
    task.wait(0.8999999999999999)

    local v40 = false
    local v41, v42

    p48.Controllers.Boat:RequestResume(function(p49, p50) -- line: 431
        -- upvalues: v40 (ref), v41 (ref), v42 (ref)
        v40 = true
        v41 = p49
        v42 = p50
    end)

    local v43 = os.clock() + 15

    while not v40 and os.clock() < v43 do
        task.wait(0.1)
    end

    if v41 ~= "Seated" then
        if v41 == "Deck" and typeof(v42) == "Instance" and v42:IsA("Model") and p48.Controllers.Boat:PlaceOnDeck(v42) then
            return
        end

        p48:SpawnOnPier()
    end
end

function t2.SpawnAtResume(p51) -- line: 448
    -- upvalues: Players (copy)
    local v45 = p51.Utils.Common.Resume(p51.PlayerData:Get())

    if not v45 then
        return false
    end

    if v45.Boat == true then
        p51:Spawn()
        task.spawn(p51.ResumeOnBoat, p51)
    else
        local Position = v45.Position

        if type(Position) ~= "table" then
            return false
        end

        local v47 = tonumber(Position[1])
        local v49 = tonumber(Position[2])
        local v51 = tonumber(Position[3])

        if not (v47 and v49 and v51) or p51.SubIslandsMisc and p51.SubIslandsMisc:Contains((Vector3.new(v47, v49, v51))) then
            return false
        end

        local LocalPlayer = Players.LocalPlayer
        local v52 = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

        if not v52:WaitForChild("HumanoidRootPart", 10) then
            return false
        end

        if not p51.Modules.Fishing.ThrowArea.IsInside(p51.Modules.World.WorldFolder.Interactable("Throw"), (Vector3.new(v47, v49, v51))) then
            return p51:SpawnOnPier()
        end

        v52:PivotTo(CFrame.new(v47, v49 + 0.5, v51))
    end

    return true
end

function t2.WaitForData(p52) -- line: 483
    local v53 = os.clock() + 20

    while true do
        if os.clock() < v53 then
            local v54 = p52.PlayerData:Get()

            if not (v54 and v54.World) then
                task.wait(0.05)
                continue
            end

            break
        end

        warn("world_loader_no_playerdata: falling back to World 1")

        return
    end
end

function t2.HideInstance(_, p54, p55) -- line: 495
    -- upvalues: t1 (copy)
    if p55:IsA("BasePart") then
        if p54.Parts[p55] == nil then
            p54.Parts[p55] = p55.CanCollide
        end

        p55.LocalTransparencyModifier = 1
        p55.CanCollide = false
    elseif p55:IsA("Decal") or p55:IsA("Texture") then
        if p54.Transparencies[p55] == nil then
            p54.Transparencies[p55] = p55.Transparency
        end

        p55.Transparency = 1
    elseif p55:IsA("Humanoid") then
        if p54.NameDisplay[p55] == nil then
            p54.NameDisplay[p55] = p55.DisplayDistanceType
        end

        p55.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    elseif p55:IsA("BillboardGui") or p55:IsA("SurfaceGui") or p55:IsA("Highlight") or p55:IsA("Light") or t1[p55.ClassName] then
        if p54.Enabled[p55] == nil then
            p54.Enabled[p55] = p55.Enabled
        end

        p55.Enabled = false

        if p55:IsA("ParticleEmitter") then
            p55:Clear()
        end
    end
end

function t2.ReleaseInstance(_, p57, p58) -- line: 525
    local v55 = p57.Parts[p58]

    if v55 ~= nil then
        p57.Parts[p58] = nil
        p58.LocalTransparencyModifier = 0
        p58.CanCollide = v55
    end

    local v56 = p57.Transparencies[p58]

    if v56 ~= nil then
        p57.Transparencies[p58] = nil
        p58.Transparency = v56
    end

    local v57 = p57.Enabled[p58]

    if v57 ~= nil then
        p57.Enabled[p58] = nil
        p58.Enabled = v57
    end

    local v58 = p57.NameDisplay[p58]

    if v58 ~= nil then
        p57.NameDisplay[p58] = nil
        p58.DisplayDistanceType = v58
    end
end

function t2.Hide(p59, p60) -- line: 553
    local Character = p60.Character

    if Character then
        local v59 = p59.States[p60]

        if not v59 or v59.Character ~= Character then
            p59:Show(p60)

            local t9 = {
                Character = Character,
                Parts = {},
                Transparencies = {},
                Enabled = {},
                NameDisplay = {}
            }

            p59.States[p60] = t9

            for _, descendant in ipairs(Character:GetDescendants()) do
                p59:HideInstance(t9, descendant)
            end

            t9.Connection = Character.DescendantAdded:Connect(function(p61) -- line: 578
                -- upvalues: p59 (copy), p60 (copy), t9 (copy)
                if p59.States[p60] == t9 then
                    p59:HideInstance(t9, p61)
                end
            end)
            t9.RemovingConnection = Character.DescendantRemoving:Connect(function(p62) -- line: 583
                -- upvalues: p59 (copy), t9 (copy)
                p59:ReleaseInstance(t9, p62)
            end)
        end
    end
end

function t2.Show(p63, p64) -- line: 588
    local v60 = p63.States[p64]

    if not v60 then
        return
    end

    p63.States[p64] = nil

    if v60.Connection then
        v60.Connection:Disconnect()
        v60.RemovingConnection:Disconnect()
    end

    for v61, v62 in pairs(v60.Parts) do
        if v61.Parent then
            v61.LocalTransparencyModifier = 0
            v61.CanCollide = v62
        end
    end

    for v63, v64 in pairs(v60.Transparencies) do
        if v63.Parent then
            v63.Transparency = v64
        end
    end

    for v65, v66 in pairs(v60.Enabled) do
        if v65.Parent then
            v65.Enabled = v66
        end
    end

    for v67, v68 in pairs(v60.NameDisplay) do
        if v67.Parent then
            v67.DisplayDistanceType = v68
        end
    end

    for _, v69 in ipairs(p63.ShownCallbacks) do
        task.spawn(v69, p64)
    end
end

function t2.SharesWorld(p65, p66) -- line: 626
    -- upvalues: Players (copy), t2 (copy)
    if p66 == Players.LocalPlayer then
        return true
    end

    local Replica = rawget(t2, "Replica")

    if Replica and Replica.Data.Vanished and Replica.Data.Vanished[tostring(p66.UserId)] then
        return false
    end

    local v70 = p65:WorldOf(Players.LocalPlayer)
    local v71 = p65:WorldOf(p66)

    if v70 == nil or v71 == nil then
        return true
    end

    if v70 ~= v71 then
        return false
    end

    if v70 ~= "Pond" then
        return true
    end

    local v72 = p65:PondOf(Players.LocalPlayer)
    local v73 = p65:PondOf(p66)

    if v72 == nil or v73 == nil then
        return true
    end

    return v72 == v73
end

function t2.Refresh(p67, p68, p69) -- line: 650
    -- upvalues: Players (copy)
    if p68 == Players.LocalPlayer then
        return
    end

    local v74 = p67:SharesWorld(p68)
    local v75 = p67.States[p68] ~= nil

    if p69 then
        if v74 and v75 then
            p67.WarpEffect:Arrive(p68, function() -- line: 658
                -- upvalues: p67 (copy), p68 (copy)
                p67:Show(p68)
            end)

            return
        end

        if not v74 and not v75 then
            p67.WarpEffect:Depart(p68, function() -- line: 664
                -- upvalues: p67 (copy), p68 (copy)
                p67:Hide(p68)
            end)

            return
        end
    end

    p67.WarpEffect:Cancel(p68)

    if v74 then
        p67:Show(p68)
    else
        p67:Hide(p68)
    end
end

function t2.RefreshAll(p70) -- line: 678
    -- upvalues: Players (copy)
    for _, player in ipairs(Players:GetPlayers()) do
        p70:Refresh(player)
    end
end

function t2.Reapply(p71) -- line: 684
    for v76, v77 in pairs(p71.States) do
        local Character = v77.Character

        if Character and Character.Parent then
            for _, descendant in ipairs(Character:GetDescendants()) do
                p71:HideInstance(v77, descendant)
            end
        else
            v77.Connection:Disconnect()
            v77.RemovingConnection:Disconnect()
            p71.States[v76] = nil
        end
    end
end

function t2.Bind(p72, p73) -- line: 699
    p72:Refresh(p73)
    p73.CharacterAdded:Connect(function() -- line: 702
        -- upvalues: p72 (copy), p73 (copy)
        p72:Show(p73)
        p72:Refresh(p73)
        p72:FlushWhenReady(p73)
    end)
end

function t2.Sync(p74) -- line: 709
    -- upvalues: Players (copy)
    local Worlds, PondOf = p74.Replica.Data.Worlds, p74.Replica.Data.PondOf
    local v78 = p74.Replica.Data.Vanished or {}
    local t10 = {}
    local t11 = {}
    local t12 = {}

    for _, player in ipairs(Players:GetPlayers()) do
        local v79 = tostring(player.UserId)
        local v80 = Worlds[v79]
        local v81 = p74.Known[v79]

        if v80 ~= v81 then
            p74.Known[v79] = v80
            table.insert(t10, {
                Player = player,
                New = v80,
                Old = v81
            })
        end

        local v82 = p74.KnownPond[v79]

        if PondOf[v79] ~= v82 then
            p74.KnownPond[v79] = PondOf[v79]
            t11[player] = true

            if player == Players.LocalPlayer and v82 ~= nil and PondOf[v79] ~= nil then
                task.spawn(p74.Spawn, p74)
            end
        end

        local v83 = v78[v79] == true

        if v83 ~= (p74.KnownVanished[v79] == true) then
            local KnownVanished = p74.KnownVanished

            if v83 then
                KnownVanished[v79] = true
            else
                KnownVanished[v79] = nil
            end

            t11[player] = true
        end
    end

    for _, v84 in ipairs(t10) do
        p74:Announce(v84.Player, v84.New, v84.Old)
        t11[v84.Player] = true

        if v84.Old ~= nil and v84.New ~= nil then
            t12[v84.Player] = true
        end
    end

    if t11[Players.LocalPlayer] then
        p74:RefreshAll()
    else
        for v85 in pairs(t11) do
            p74:Refresh(v85, t12[v85])
        end
    end

    p74:FirePondsChanged()
end

function t2.FirePondsChanged(p75) -- line: 759
    for _, v86 in ipairs(p75.PondsChangedCallbacks) do
        task.spawn(v86)
    end
end

function t2.AttachPond(p76, p77) -- line: 765
    -- upvalues: t2 (copy)
    local v87 = tostring(p77.Data.OwnerUserId)

    t2.PondReplicas[v87] = p77
    p77:OnChange(function() -- line: 768
        -- upvalues: p76 (copy)
        p76:FirePondsChanged()
    end)
    p77.Maid:Add(function() -- line: 771
        -- upvalues: p76 (copy), p77 (copy), v87 (copy), t2 (copy)
        if t2.PondReplicas[v87] == p77 then
            t2.PondReplicas[v87] = nil
        end

        p76:FirePondsChanged()
    end)
    p76:FirePondsChanged()
end

function t2.Attach(p78, p79) -- line: 780
    p78.Replica = p79
    p79:OnChange(function() -- line: 782
        -- upvalues: p78 (copy)
        p78:Sync()
    end)
    p78:Sync()
end

function t2.Init(p80) -- line: 788
    -- upvalues: Players (copy)
    p80.IslandMisc = require(script.IslandMisc)
    setmetatable(p80.IslandMisc, {
        __index = p80
    })
    task.spawn(p80.IslandMisc.Init, p80.IslandMisc)
    p80.SubIslandsMisc = require(script.SubIslandsMisc)
    setmetatable(p80.SubIslandsMisc, {
        __index = p80
    })
    task.spawn(p80.SubIslandsMisc.Init, p80.SubIslandsMisc)
    p80.WarpEffect = require(script.WarpEffect)
    p80:WaitForData()
    p80:Ensure()

    if not p80:SpawnAtResume() then
        p80:Spawn()
    end

    Players.LocalPlayer.CharacterAdded:Connect(function(p81) -- line: 803
        -- upvalues: p80 (copy)
        p80:Spawn(p81)
    end)
    Players.PlayerAdded:Connect(function(p82) -- line: 807
        -- upvalues: p80 (copy)
        p80:Bind(p82)

        if rawget(p80, "Replica") then
            p80:Sync()
        end
    end)
    Players.PlayerRemoving:Connect(function(p83) -- line: 813
        -- upvalues: p80 (copy)
        p80.WarpEffect:Cancel(p83)

        local v88 = p80.States[p83]

        if v88 then
            v88.Connection:Disconnect()
            v88.RemovingConnection:Disconnect()
            p80.States[p83] = nil
        end

        local v89 = tostring(p83.UserId)
        local v90 = p80.Known[v89]
        local v91 = p80.Pending[p83] == nil

        p80.Known[v89] = nil
        p80.KnownPond[v89] = nil
        p80.KnownVanished[v89] = nil
        p80.Pending[p83] = nil

        if v90 and v91 then
            p80:FireWorldChanged(p83, nil, v90, nil)
        end
    end)

    for _, player in ipairs(Players:GetPlayers()) do
        p80:Bind(player)
    end

    local Replica = p80.Controllers.Replica

    Replica.RequestData()
    Replica.OnNew("Islands", function(p84) -- line: 838
        -- upvalues: p80 (copy)
        p80:Attach(p84)
    end)
    Replica.OnNew("Pond", function(p85) -- line: 841
        -- upvalues: p80 (copy)
        p80:AttachPond(p85)
    end)
    task.spawn(function() -- line: 845
        -- upvalues: p80 (copy)
        while true do
            task.wait(1)
            p80:Reapply()
        end
    end)
end

return t2
