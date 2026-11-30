-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local Movement = Enum.AnimationPriority.Movement
local t1 = {}

t1.CastAnims = { "Rod Throw (Idle To Hold)", "Rod Throw (Hold)", "Rod Throw (Hold To Throw)", "Rod Idle" }

function t1.GetAnimator(p1) -- line: 16
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

    if Animator ~= p1.Animator then
        p1.Animator = Animator
        p1.AnimTracks = {}
        p1.CurrentRodTrack = nil
        p1.HoldTracks = {}
        p1.HoldTrack = nil
        p1.HoldId = nil
    end

    return Animator
end

function t1.GetTrack(p2, p3) -- line: 31
    p2.AnimTracks = p2.AnimTracks or {}

    if p2.AnimTracks[p3] then
        return p2.AnimTracks[p3]
    end

    local Animator = p2.Animator
    local v1 = p2.Modules.World.PrefabFolder.Get("Animations", 0)
    local v2 = v1 and v1:FindFirstChild(p3)

    if Animator and v2 and v2:IsA("Animation") then
        local track = Animator:LoadAnimation(v2)

        p2.AnimTracks[p3] = track

        return track
    end

    return nil
end

function t1.PreloadRodAnims(p4) -- line: 47
    -- upvalues: t1 (copy)
    for _, v3 in t1.CastAnims do
        p4:GetTrack(v3)
    end
end

function t1.WatchTrack(p5, p6, p7) -- line: 53
    p5.Watched = p5.Watched or {}

    if p5.Watched[p6] then
        return
    end

    p5.Watched[p6] = true
    task.delay(3, function() -- line: 60
        -- upvalues: p5 (copy), p6 (copy), p7 (copy)
        if p7.Length <= 0 then
            p5.Modules.Fishing.ThrowCodes.Report("client", "anim_dead", {
                Detail = p6
            })
        end
    end)
end

function t1.PlayRodAnim(p8, p9, p10, p11) -- line: 67
    if not p8:GetAnimator() then
        p8.Modules.Fishing.ThrowCodes.Report("client", "no_animator")

        return nil
    end

    local Track = p8:GetTrack(p9)

    if Track then
        local v4 = p11 or 0.1

        if p8.CurrentRodTrack and p8.CurrentRodTrack ~= Track then
            p8.CurrentRodTrack:Stop(v4)
        end

        Track.Priority = Enum.AnimationPriority.Action
        Track.Looped = p10
        Track:Play(v4)
        p8:WatchTrack(p9, Track)
        p8.CurrentRodTrack = Track

        return Track
    end

    p8.Modules.Fishing.ThrowCodes.Report("client", "anim_missing", {
        Detail = p9
    })

    return nil
end

function t1.PlayCharge(p12) -- line: 89
    p12.Charging = true

    local t2 = {}

    p12.AnimToken = t2

    local function playHold() -- line: 93
        -- upvalues: p12 (copy), t2 (copy), playHold (copy)
        if p12.AnimToken == t2 and p12.Charging then
            local v5 = p12:PlayRodAnim("Rod Throw (Hold)", true, 0.15)

            if not v5 then
                return
            end

            v5.Stopped:Once(playHold)
        end
    end

    local v6 = p12:PlayRodAnim("Rod Throw (Idle To Hold)", false, 0.1)

    if v6 then
        v6.Stopped:Once(playHold)
    elseif p12.AnimToken == t2 then
        if not p12.Charging then
            return
        end

        local v7 = p12:PlayRodAnim("Rod Throw (Hold)", true, 0.15)

        if v7 then
            v7.Stopped:Once(playHold)
        end
    end
end

function t1.PlayThrow(p13, p14, p15) -- line: 110
    p13.Charging = false

    local t3 = {}

    p13.AnimToken = t3

    local v8 = false

    local function settle() -- line: 116
        -- upvalues: p13 (copy), t3 (copy), v8 (ref)
        if not v8 and p13.AnimToken == t3 then
            v8 = true
            p13:PlayRodAnim("Rod Idle", true, 0.2)
        end
    end

    local CastFeel = p13.Config.PolishConfig.CastFeel
    local v10 = p13.Cinematic:CastSpeed()
    local v11 = 0.1833 / v10
    local n1 = 1

    if p14 then
    elseif p15 and v11 < p15 then
        n1 = math.max(v11 / p15, CastFeel.SwingMinRate, 0.05)
    end

    local v13 = p13:PlayRodAnim("Rod Throw (Hold To Throw)", false, 0.08 / v10)

    if v13 then
        v13:AdjustSpeed(v10 * n1)
    end

    local t4 = {
        AtRelease = false,
        Launched = false,
        Launch = nil,
        Token = t3,
        Ready = p14
    }

    p13.Swing = t4

    t4.Launch = function() -- line: 139
        -- upvalues: p13 (copy), t3 (copy), settle (copy), v10 (copy), v13 (copy), t4 (copy)
        local v14 = true

        if t4.Launched then
        elseif p13.AnimToken == t3 then
            t4.Launched = true

            if v13 then
                v13:AdjustSpeed(v10)
            end

            v14 = false
        end

        if v14 then
            return
        end

        p13.Cinematic:BeginFlight()
        task.delay(1.15 / v10, settle)
    end

    task.delay(v11 / n1, function() -- line: 151
        -- upvalues: p13 (copy), t3 (copy), CastFeel (copy), v10 (copy), v13 (copy), t4 (copy)
        if p13.AnimToken == t3 then
            t4.AtRelease = true

            if t4.Ready then
                t4.Launch()
            elseif v13 then
                v13:AdjustSpeed(v10 * math.max(CastFeel.SwingWaitRate, 0.05))
            end
        end
    end)

    if v13 then
        v13.Stopped:Once(function() -- line: 164
            -- upvalues: p13 (copy), t3 (copy), v8 (ref), t4 (copy)
            if not t4.Launched or v8 or p13.AnimToken ~= t3 then
                return
            end

            v8 = true
            p13:PlayRodAnim("Rod Idle", true, 0.2)
        end)
    end
end

function t1.ServerReady(p16) -- line: 172
    local Swing = p16.Swing

    if Swing and p16.AnimToken and Swing.Token == p16.AnimToken then
        Swing.Ready = true

        if Swing.AtRelease and Swing.Launch then
            Swing.Launch()
        end
    else
        p16:PlayThrow(true)
    end
end

function t1.Stop(p17, p18) -- line: 184
    p17.AnimToken = nil
    p17.Charging = false

    if p17.CurrentRodTrack then
        p17.CurrentRodTrack:Stop(p18 or 0.2)
        p17.CurrentRodTrack = nil
    end
end

function t1.GetHoldTrack(p19, p20) -- line: 193
    -- upvalues: Movement (copy)
    p19.HoldTracks = p19.HoldTracks or {}

    if p19.HoldTracks[p20] then
        return p19.HoldTracks[p20]
    end

    local Animator = p19.Animator

    if not Animator then
        return nil
    end

    local Animation = Instance.new("Animation")

    Animation.AnimationId = p20

    local track = Animator:LoadAnimation(Animation)

    track.Priority = Movement
    track.Looped = true
    p19.HoldTracks[p20] = track

    return track
end

function t1.HoldAnimationId(p21) -- line: 211
    local Fishing = p21.Controllers.Fishing

    if Fishing and Fishing:IsRodHeld() then
        local Shown = p21.Content.Item.Skin:GetShown(p21.PlayerData:Get())

        return p21.Config.RodAnimationConfig.For(Shown)
    end

    return p21:OverheadAnimationId()
end

function t1.HeldFishSize(p22) -- line: 220
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local Tool = Character and Character:FindFirstChildOfClass("Tool")

    if not Tool then
        return nil
    end

    local Inventory = (p22.PlayerData:Get() or {}).Inventory
    local v15 = Inventory and Inventory[Tool.Name]

    if not v15 or v15.Type ~= "Fish" then
        return nil
    end

    local Handle = Tool:FindFirstChild("Handle")
    local Model = Handle and Handle:FindFirstChildOfClass("Model")
    local v16 = Model and Model.PrimaryPart

    return v16 and v16.Size
end

function t1.OverheadAnimationId(p23) -- line: 237
    local OverheadHoldConfig = p23.Config.OverheadHoldConfig
    local v17 = p23:HeldFishSize()

    if v17 and OverheadHoldConfig.Enabled() and OverheadHoldConfig.IsOverhead(v17) then
        return OverheadHoldConfig.ResolveAnimationId()
    end

    return nil
end

function t1.StopHold(p24, p25) -- line: 246
    if p24.HoldTrack then
        p24.HoldTrack:Stop(p25 or 0.25)
    end

    p24.HoldTrack = nil
    p24.HoldId = nil
end

function t1.RefreshHold(p26) -- line: 254
    if not p26:GetAnimator() then
        p26.HoldTrack = nil
        p26.HoldId = nil

        return
    end

    p26:PreloadRodAnims()

    local v18 = p26:HoldAnimationId()

    if v18 == p26.HoldId and p26.HoldTrack and p26.HoldTrack.IsPlaying then
        return
    end

    p26:StopHold()

    if v18 then
        local HoldTrack = p26:GetHoldTrack(v18)

        if HoldTrack then
            HoldTrack:Play(0.25)
            p26.HoldTrack = HoldTrack
            p26.HoldId = v18
        else
            warn(string.format("[RodAnimations] could not load hold animation %s", v18))
        end
    end
end

function t1.Init(p27) -- line: 283
    -- upvalues: Players (copy)
    p27.HoldTracks = {}

    local function refresh() -- line: 286
        -- upvalues: p27 (copy)
        p27:RefreshHold()
    end

    local t5 = {}

    local function onTool(p28) -- line: 292
        -- upvalues: p27 (copy), refresh (copy), Players (copy)
        if p28:IsA("Tool") then
            task.defer(refresh)

            if p28.Parent == Players.LocalPlayer.Character and not p28:FindFirstChild("Handle") then
                task.spawn(function() -- line: 298
                    -- upvalues: p28 (copy), p27 (copy), Players (copy)
                    local v19 = p28:WaitForChild("Handle", 5)

                    if v19 and (v19:FindFirstChildOfClass("Model") or v19.ChildAdded:Wait()) and p28.Parent == Players.LocalPlayer.Character then
                        p27:RefreshHold()
                    end
                end)
            end
        end
    end

    local function bindCharacter(p29) -- line: 308
        -- upvalues: refresh (copy), t5 (copy), onTool (copy)
        for _, v20 in t5 do
            v20:Disconnect()
        end

        table.clear(t5)

        if not p29 then
            return
        end

        table.insert(t5, p29.ChildAdded:Connect(onTool))
        table.insert(t5, p29.ChildRemoved:Connect(onTool))
        task.defer(refresh)
    end

    bindCharacter(Players.LocalPlayer.Character)
    Players.LocalPlayer.CharacterAdded:Connect(bindCharacter)

    for _, v21 in ipairs({ "RodEquipped", "SkinEquipped", "SkinSerialEquipped", "SkinDisplayed", "SkinDisplaySerial", "Skins" }) do
        p27.PlayerData:OnUpdate(v21, refresh)
    end
end

return t1
