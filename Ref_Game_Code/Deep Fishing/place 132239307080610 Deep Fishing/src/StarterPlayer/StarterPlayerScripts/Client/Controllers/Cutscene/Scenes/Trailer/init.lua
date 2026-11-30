-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local UserInputService = game:GetService("UserInputService")
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local Kit = require(script.Kit)
local Ui = require(script.Ui)
local Fx = require(script.Fx)
local Sets = require(script.Sets)
local Actor = require(script.Actor)
local t1 = {
    "Hook",
    "Progress",
    "Discover",
    "Spectacle",
    "Finale"
}
local t2 = {
    Flop = 0,
    Follow = 1.5,
    Deeper = 3,
    Pop = 4.7,
    Power = 5.6,
    Farther = 6.25,
    Galaxy = 8.25,
    WayFarther = 8.75,
    Dive = 10.65,
    Catches = 12.55,
    Mutations = 15.95,
    Worlds = 18.55,
    Events = 22.35,
    Leviathan = 25.75,
    Return = 28.55,
    Mega = 29.95,
    Deep = 32.95,
    Hold = 34.55,
    King = 35.55,
    Win = 39.25,
    End = 42.1
}
local v1 = CFrame.new(0, 2.5, 7)
local t3 = {
    TravelingMerchants = true
}

local function isLiveSet(p1) -- line: 63
    -- upvalues: t3 (copy)
    if t3[p1] ~= true and p1 ~= "ThunderStrike" and p1 ~= "LeviathanEvent" and p1:match("Model_Client$") == nil then
        return p1:match("^BossEvent") ~= nil
    end

    return true
end

local t4 = {
    { "Items", "Fish", "World 1" },
    { "Items", "Fish", "World 2" },
    { "Items", "Fish", "Exclusive" },
    { "Items", "Obstacle" },
    { "Items", "Rod", "Wooden Rod" },
    { "Items", "Rod", "Gold Rod" },
    { "Items", "Rod", "Galaxy Rod" },
    { "Items", "RodSkins", "Voidreaper Rod" },
    { "Assets", "RodBodyVFX", "Voidreaper Rod" },
    { "Assets", "RodThrowVFX", "Voidreaper Rod" },
    { "Assets", "BossEvents", "SunkenKingModel" },
    { "Assets", "AdminAbuse", "Models", "CrownbreakerLeviathanModel" },
    { "Assets", "Cutscenes", "Vehicles" },
    { "World", "MutationEvents" }
}
local t5 = {
    "SFX",
    "Fishing",
    "BossEvents",
    "Mutations",
    "SoundPack",
    "UI"
}

return function(p2, p3) -- line: 92
    -- upvalues: Players (copy), ContentProvider (copy), ReplicatedStorage (copy), SoundService (copy), UserInputService (copy), SFXFolder (copy), Kit (copy), Ui (copy), Fx (copy), Sets (copy), Actor (copy), t1 (copy), t2 (copy), v1 (copy), t3 (copy), t4 (copy), t5 (copy)
    local v2 = p3

    p3 = p3 or {}
    v2 = p3

    local Parent = require(script.Parent.Parent)
    local LocalPlayer = Players.LocalPlayer
    local _CFrame = workspace.CurrentCamera.CFrame

    p2.FadeFrame.BackgroundTransparency = 0
    p2:Letterbox(false, 0.01)

    local MouseIconEnabled = UserInputService.MouseIconEnabled

    UserInputService.MouseIconEnabled = false
    p2:Track(function() -- line: 105
        -- upvalues: MouseIconEnabled (copy), UserInputService (copy)
        UserInputService.MouseIconEnabled = MouseIconEnabled
    end)

    local Music = SoundService:FindFirstChild("Music")

    if Music and Music:IsA("SoundGroup") then
        local Volume = Music.Volume

        Music.Volume = 0
        p2:Track(function() -- line: 113
            -- upvalues: Music (copy), Volume (copy), Kit (copy)
            Kit.tween(Music, 1.5, {
                Volume = Volume
            })
        end)
    end

    p2:HideOthers()

    local t6 = {}
    local t7 = {}

    local function hideTree(p4) -- line: 126
        -- upvalues: t6 (copy), t7 (copy)
        for _, descendant in ipairs(p4:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.LocalTransparencyModifier < 1 then
                t6[descendant] = descendant.LocalTransparencyModifier
                descendant.LocalTransparencyModifier = 1
            elseif (descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") or descendant:IsA("Trail")) and descendant.Enabled then
                t7[descendant] = true
                descendant.Enabled = false
            end
        end

        if p4:IsA("BasePart") and p4.LocalTransparencyModifier < 1 then
            t6[p4] = p4.LocalTransparencyModifier
            p4.LocalTransparencyModifier = 1
        end
    end

    local ok

    for _, child in ipairs(workspace:GetChildren()) do
        ok = child.Name

        if t3[ok] == true or ok == "ThunderStrike" or ok == "LeviathanEvent" or ok:match("Model_Client$") ~= nil or ok:match("^BossEvent") ~= nil then
            hideTree(child)
        end
    end

    local connection = workspace.ChildAdded:Connect(function(p5) -- line: 146
        -- upvalues: hideTree (copy), t3 (copy)
        local Name = p5.Name

        if t3[Name] == true or Name == "ThunderStrike" or Name == "LeviathanEvent" or Name:match("Model_Client$") ~= nil or Name:match("^BossEvent") ~= nil then
            hideTree(p5)
        end
    end)
    local t8 = {}
    local BossEvents = SoundService:FindFirstChild("BossEvents")

    if BossEvents then
        for _, descendant in ipairs(BossEvents:GetDescendants()) do
            if descendant:IsA("Sound") then
                t8[descendant.Name] = true
            end
        end
    end

    local connection2 = SFXFolder().ChildAdded:Connect(function(p6) -- line: 161
        -- upvalues: t8 (copy)
        if p6:IsA("Sound") and t8[p6.Name] then
            p6.Volume = 0
        end
    end)

    p2:Track(function() -- line: 166
        -- upvalues: t6 (copy), t7 (copy), connection (copy), connection2 (copy)
        connection:Disconnect()
        connection2:Disconnect()

        for v4, v5 in pairs(t6) do
            if v4.Parent then
                v4.LocalTransparencyModifier = v5
            end
        end

        for v6 in pairs(t7) do
            if v6.Parent then
                v6.Enabled = true
            end
        end
    end)
    p2:HoldDaylight()
    p2:HoldWeather()

    local t9 = {}
    local v7 = false
    local v8 = false
    local t10 = {
        CatchPopup = true,
        DiscoveryTag = true,
        MutatedPopup = true
    }

    local function hide(p7) -- line: 191
        -- upvalues: p2 (copy), t9 (copy), v7 (ref), v8 (ref), t10 (copy)
        if v8 or not p7:IsA("BillboardGui") and not p7:IsA("SurfaceGui") or t10[p7.Name] or p7:IsDescendantOf(p2.Folder) or t9[p7] ~= nil then
            return
        end

        t9[p7] = p7.Enabled
        v7 = true
        p7.Enabled = false
        v7 = false
        p2:Track(p7:GetPropertyChangedSignal("Enabled"):Connect(function() -- line: 200
            -- upvalues: p7 (copy), t9 (copy), v7 (ref)
            if v7 then
                return
            end

            t9[p7] = p7.Enabled

            if p7.Enabled then
                v7 = true
                p7.Enabled = false
                v7 = false
            end
        end))
    end

    local DescendantAdded

    for _, v9 in ipairs({
            workspace,
            LocalPlayer:WaitForChild("PlayerGui")
        }) do
        for _, descendant in ipairs(v9:GetDescendants()) do
            hide(descendant)
        end

        DescendantAdded = v9.DescendantAdded
        p2:Track(DescendantAdded:Connect(function(p8) -- line: 216
            -- upvalues: hide (copy)
            task.defer(hide, p8)
        end))
    end

    p2:Track(function() -- line: 220
        -- upvalues: t9 (copy), v7 (ref), v8 (ref)
        v8 = true

        for v10, v11 in pairs(t9) do
            if v10.Parent then
                v7 = true
                v10.Enabled = v11
                v7 = false
            end
        end
    end)

    local t11 = {
        STAND = Vector3.new(-1244, 17.29, 89),
        FORWARD = Vector3.new(0, 0, -1),
        RIGHT = Vector3.new(1, 0, 0),
        UP = Vector3.new(0, 1, 0),
        WATER_Y = 15.57,
        D = p2,
        Cutscene = Parent,
        Player = LocalPlayer,
        B = t2,
        Kit = Kit,
        Sets = Sets,
        Args = p3
    }
    local t12 = {
        T = 0,
        S = 0
    }

    t11.Clock = t12

    local v12 = false
    local t13 = {}
    local t14 = {}
    local v13 = false
    local n1 = 1

    function t11.at(p9, p10, p11) -- line: 255
        -- upvalues: t13 (copy), v13 (ref), n1 (ref)
        local t15 = {
            At = p9,
            Fn = p10,
            Setup = p11 == true,
            Order = #t13
        }

        if not v13 then
            table.insert(t13, t15)

            return
        end

        local v14 = n1

        while t13[v14] and t13[v14].At <= p9 do
            v14 += 1
        end

        table.insert(t13, v14, t15)
    end

    function t11.every(p12) -- line: 268
        -- upvalues: t14 (copy)
        table.insert(t14, p12)

        return function() -- line: 270
            -- upvalues: p12 (copy), t14 (copy)
            local v15 = table.find(t14, p12)

            if v15 then
                table.remove(t14, v15)
            end
        end
    end

    function t11.shot(p13, p14) -- line: 278
        -- upvalues: p2 (copy), t11 (copy), t12 (copy)
        t11.at(p13, function() -- line: 279
            -- upvalues: p13 (copy), p14 (copy), p2 (copy), t12 (copy)
            local v16 = false

            p2:Shot(function(_, p16) -- line: 281
                -- upvalues: v16 (ref), p13 (copy), p14 (copy), t12 (copy)
                local v17 = t12.T - p13
                local v18, v19, v20 = pcall(p14, v17, p16)

                if v18 then
                    return v19, v20
                end

                if not v16 then
                    v16 = true
                    warn(string.format("[Trailer] shot %.2f: %s", p13, (tostring(v19))))
                end

                return workspace.CurrentCamera.CFrame, nil
            end)
        end)
    end

    function t11.span(p17, p18, p19, p20) -- line: 295
        -- upvalues: t11 (copy), t12 (copy)
        t11.at(p17, function() -- line: 296
            -- upvalues: p18 (copy), p19 (copy), p20 (copy), t11 (copy), t12 (copy)
            local S = t12.S
            local v21

            v21 = t11.every(function(_, p22, p23) -- line: 299
                -- upvalues: S (copy), v21 (ref), p18 (copy), p19 (copy), p20 (copy)
                local v23 = math.clamp((p22 - S) / p18, 0, 1)

                p19(v23, p22 - S, p23)

                if v23 >= 1 then
                    v21()

                    if p20 then
                        p20()
                    end
                end
            end)
        end)
    end

    function t11.sfx(p24, p25, p26, p27) -- line: 311
        -- upvalues: p2 (copy)
        local v26 = p2:Sound(p24, (p26 or 1) * (if p2.TimeScale < 0.9 then 0.65 else 1), p25)

        if v26 then
            v26:SetAttribute("TrailerSound", true)

            if p27 then
                v26.TimePosition = p27
            end
        end

        return v26
    end

    function t11.bed(p28, p29, p30) -- line: 321
        -- upvalues: p2 (copy)
        local v28 = p2:Loop(p28, if p30 then 0 else p29)

        if v28 then
            v28:SetAttribute("TrailerSound", true)

            if p30 then
                p2:FadeSound(v28, p29, p30)
            end
        end

        return v28
    end

    t11.Created = {}
    t11.Ui = Ui.new(p2)
    t11.Fx = Fx.new(t11)
    t11.Counter = t11.Ui:Counter()
    t11.Actor = Actor.new(t11, CFrame.lookAt(Vector3.new(-1244, 17.29, 89), (Vector3.new(-1244, 17.29, 88))))

    if not t11.Actor then
        warn("[Trailer] could not clone the player's character")

        return
    end

    local elapsed = os.clock()

    local function trace(p31) -- line: 343
        -- upvalues: v2 (ref), elapsed (copy)
        if v2.Trace then
            print(string.format("[TrailerTrace] %s at %.2f s", p31, os.clock() - elapsed))
        end
    end

    if v2.Trace then
        print(string.format("[TrailerTrace] %s at %.2f s", "actor ready", os.clock() - elapsed))
    end

    local result, ok2, v29

    for _, v30 in ipairs(t1) do
        local v31 = script:FindFirstChild(v30)

        if v31 and v31:IsA("ModuleScript") then
            result = function() -- line: 352
                -- upvalues: t11 (copy), v31 (copy)
                require(v31)(t11)
            end

            ok2, result = pcall(result)
            v29 = v30 .. " built"

            if v2.Trace then
                print(string.format("[TrailerTrace] %s at %.2f s", v29, os.clock() - elapsed))
            end

            if not ok2 then
                warn(string.format("[Trailer] section %s failed to build: %s", v30, (tostring(result))))
            end
        end
    end

    t11.Created = t11.Created or {}

    local function sweep(p32, p33, p34) -- line: 366
        -- upvalues: t11 (copy)
        t11.at(p32, function() -- line: 367
            -- upvalues: p33 (copy), p34 (copy), t11 (copy)
            for i = #t11.Created, 1, -1 do
                local v32 = t11.Created[i]

                if v32.At >= p33 and v32.At < p34 then
                    if v32.Model.Parent then
                        v32.Model:Destroy()
                    end

                    table.remove(t11.Created, i)
                end
            end
        end, true)
    end

    local Mutations = t2.Power
    local v33 = t2.Power - 0.5
    local Prefabs = t11.at
    local n2 = -1

    Prefabs(Mutations, function() -- line: 367
        -- upvalues: t11 (copy), v33 (copy), n2 (copy)
        for i = #t11.Created, 1, -1 do
            local v34 = t11.Created[i]

            if v34.At >= n2 and v34.At < v33 then
                if v34.Model.Parent then
                    v34.Model:Destroy()
                end

                table.remove(t11.Created, i)
            end
        end
    end, true)
    Mutations = t2.Mutations

    local v35 = t2.Power - 0.5
    local v36 = t2.Mutations - 0.5

    t11.at(Mutations, function() -- line: 367
        -- upvalues: t11 (copy), v35 (copy), v36 (copy)
        for i = #t11.Created, 1, -1 do
            local v37 = t11.Created[i]

            if v37.At >= v35 and v37.At < v36 then
                if v37.Model.Parent then
                    v37.Model:Destroy()
                end

                table.remove(t11.Created, i)
            end
        end
    end, true)
    Mutations = t2.Leviathan

    local v38 = t2.Mutations - 0.5
    local v39 = t2.Leviathan - 0.5

    t11.at(Mutations, function() -- line: 367
        -- upvalues: t11 (copy), v38 (copy), v39 (copy)
        for i = #t11.Created, 1, -1 do
            local v40 = t11.Created[i]

            if v40.At >= v38 and v40.At < v39 then
                if v40.Model.Parent then
                    v40.Model:Destroy()
                end

                table.remove(t11.Created, i)
            end
        end
    end, true)
    Mutations = t2.Return

    local v41 = t2.Leviathan - 0.5
    local v42 = t2.Return - 0.5

    t11.at(Mutations, function() -- line: 367
        -- upvalues: t11 (copy), v41 (copy), v42 (copy)
        for i = #t11.Created, 1, -1 do
            local v43 = t11.Created[i]

            if v43.At >= v41 and v43.At < v42 then
                if v43.Model.Parent then
                    v43.Model:Destroy()
                end

                table.remove(t11.Created, i)
            end
        end
    end, true)
    Mutations = t2.Hold

    local v44 = t2.Return - 0.5
    local v45 = t2.Hold - 0.5

    t11.at(Mutations, function() -- line: 367
        -- upvalues: t11 (copy), v44 (copy), v45 (copy)
        for i = #t11.Created, 1, -1 do
            local v46 = t11.Created[i]

            if v46.At >= v44 and v46.At < v45 then
                if v46.Model.Parent then
                    v46.Model:Destroy()
                end

                table.remove(t11.Created, i)
            end
        end
    end, true)
    ok = v2.FreezeAt

    local v47 = if type(ok) == "table" then v2.FreezeAt elseif v2.FreezeAt then { v2.FreezeAt } else {}
    local v48 = false

    for _, v49 in ipairs(v47) do
        result = t11.at
        result(v49, function() -- line: 389
            -- upvalues: p2 (copy), v12 (ref), v48 (ref)
            v12 = true
            v48 = true
            p2:SetTimeScale(0)
        end)
    end

    table.sort(t13, function(p35, p36) -- line: 396
        if p35.At == p36.At then
            return p35.Order < p36.Order
        end

        return p35.At < p36.At
    end)

    if v2.From and v2.From > 0 then
        v13 = true

        while t13[n1] and t13[n1].At < v2.From do
            v47 = t13[n1]
            n1 += 1

            if v47.Setup or v47.At == 0 then
                t11.CueAt = v47.At
                Prefabs = v47.Fn
                ok, Prefabs = pcall(Prefabs)

                if not ok then
                    warn(string.format("[Trailer] setup cue %.2f: %s", v47.At, (tostring(Prefabs))))
                end
            end
        end

        t12.T = v2.From
        t12.S = v2.From
        t11.CueAt = nil
        v13 = false
    end

    local t16 = {
        p2.Folder,
        p2.Gui
    }

    Prefabs = ReplicatedStorage:FindFirstChild("Prefabs")

    for _, v50 in ipairs(t4) do
        v29 = Prefabs

        for _, v51 in ipairs(v50) do
            v29 = v29 and v29:FindFirstChild(v51)
        end

        if v29 then
            table.insert(t16, v29)
        end
    end

    for _, v52 in ipairs(t5) do
        v29 = SoundService:FindFirstChild(v52)

        if v29 then
            table.insert(t16, v29)
        end
    end

    local v53 = false

    task.spawn(function() -- line: 441
        -- upvalues: t16 (copy), v53 (ref), ContentProvider (copy)
        local PreloadAsync = ContentProvider.PreloadAsync

        pcall(PreloadAsync, ContentProvider, t16)
        v53 = true
    end)
    DescendantAdded = os.clock() + 10

    while not v53 and os.clock() < DescendantAdded do
        task.wait()
    end

    ok2 = if v53 then "assets loaded" else "asset preload timed out"

    if v2.Trace then
        print(string.format("[TrailerTrace] %s at %.2f s", ok2, os.clock() - elapsed))
    end

    task.wait(0.6)

    if v2.Trace then
        print(string.format("[TrailerTrace] %s at %.2f s", "clock starts", os.clock() - elapsed))
    end

    v13 = true
    p2.FadeFrame.BackgroundTransparency = 1
    ok = p2:OnStep(function(p37, p38) -- line: 455
        -- upvalues: t11 (copy), t12 (copy), v12 (ref), t13 (copy), t14 (copy), n1 (ref)
        if not v12 then
            t12.T += p37
            t12.S += p38
        end

        while t13[n1] and t13[n1].At <= t12.T do
            local v54 = t13[n1]

            n1 += 1
            t11.CueAt = v54.At

            local Fn = v54.Fn
            local ok, result = pcall(Fn)

            t11.CueAt = nil

            if not ok then
                warn(string.format("[Trailer] cue %.2f: %s", v54.At, (tostring(result))))
            end
        end

        local v55 = if v12 then 0 else p38

        for _, v56 in ipairs(table.clone(t14)) do
            local T, S = t12.T, t12.S
            local ok, result = pcall(v56, T, S, v55)

            if not ok then
                warn(string.format("[Trailer] update: %s", (tostring(result))))

                local v57 = table.find(t14, v56)

                if v57 then
                    table.remove(t14, v57)
                end
            end
        end
    end)
    Prefabs = v2.Until

    if not Prefabs then
        local v58 = false

        Mutations = false
        Prefabs = t2.End
    end

    local _warn

    while true do
        local v59 = true

        if t12.T < Prefabs or v12 then
            task.wait()

            local v60 = v2

            if v60.Abort then
                local v61 = v2

                v59 = not not v61.Abort()
            else
                v59 = false
            end
        end

        if v59 then
            break
        end

        if v48 then
            _warn = os.clock() + (v2.FreezeHold or 30)

            while os.clock() < _warn do
                local v62 = false

                if v2.Release and v2.Release() then
                    v62 = true
                else
                    local v63 = v2

                    if v63.Abort then
                        local v64 = v2

                        v62 = not not v64.Abort()
                    end
                end

                if v62 then
                    break
                end

                task.wait(0.1)
            end

            v48 = false
            v12 = false
            p2:SetTimeScale(1)
        end
    end

    ok()
    _warn = string.format("clock done (T %.2f)", t12.T)

    if v2.Trace then
        print(string.format("[TrailerTrace] %s at %.2f s", _warn, os.clock() - elapsed))
    end

    p2:Fade(0, 0.5).Completed:Wait()

    for _, child in ipairs(SoundService:GetChildren()) do
        if child:IsA("Sound") and child:GetAttribute("TrailerSound") then
            p2:FadeSound(child, 0, 0.3, true)
        end
    end

    p2:SetTimeScale(1)
    p2:Atmosphere(nil)
    p2:Light(nil)
    p2.Folder:ClearAllChildren()

    for _, child in ipairs(p2.Gui:GetChildren()) do
        if child ~= p2.TopBar and child ~= p2.BottomBar and child ~= p2.FadeFrame then
            child:Destroy()
        end
    end

    p2:Shot(function() -- line: 519
        -- upvalues: _CFrame (copy), v1 (copy)
        return _CFrame * v1
    end)
    task.wait()
    p2:GlideBack(1.2)
end
