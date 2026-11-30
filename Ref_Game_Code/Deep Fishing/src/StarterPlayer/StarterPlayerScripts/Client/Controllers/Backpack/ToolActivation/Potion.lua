-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {}
local track, Animator, connection
local n1 = 0

local function cancel(p1) -- line: 10
    -- upvalues: track (ref), connection (ref), n1 (ref)
    n1 += 1

    if connection then
        connection:Disconnect()
        connection = nil
    end

    if track and track.IsPlaying then
        track:Stop(p1)
    end
end

function t1.DrinkTrack(p2) -- line: 21
    -- upvalues: Players (copy), track (ref), Animator (ref)
    local v1 = p2.Config.PotionDrinkConfig.ResolveAnimationId()
    local Character = Players.LocalPlayer.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    local Animator2 = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

    if not v1 or not Animator2 then
        return nil
    end

    if not track or Animator ~= Animator2 then
        local Animation = Instance.new("Animation")

        Animation.AnimationId = v1
        track = Animator2:LoadAnimation(Animation)
        track.Priority = Enum.AnimationPriority.Action
        track.Looped = false
        Animator = Animator2
    end

    return track
end

function t1.WouldRefuse(p3, p4, p5) -- line: 41
    -- upvalues: Players (copy)
    local v2 = p4 and p4.Inventory and p4.Inventory[p5]
    local v3 = v2 and p3.Content.Item.Potion:Get(v2.Name, true)

    if not v3 or v3.Effect ~= "RestoreStreak" then
        return false
    end

    local LocalPlayer = Players.LocalPlayer

    if (LocalPlayer:GetAttribute("StreakLost") or 0) <= (LocalPlayer:GetAttribute("Streak") or 0) then
        return true
    end

    local WorldsConfig = p3.Config.WorldsConfig
    local v4 = WorldsConfig.KeyFromUIName(p4.World or "")
    local v5 = v4 and WorldsConfig.Get(v4)

    return v5 ~= nil and v5.NoFishing == true
end

function t1.OnActivated(p6, p7) -- line: 57
    -- upvalues: track (ref), connection (ref), n1 (ref)
    local GUID = p7.Slot and p7.Slot.GUID or p6.EquippedGUID

    if not GUID or track and track.IsPlaying then
        return
    end

    local function drink() -- line: 66
        -- upvalues: p6 (copy), GUID (copy)
        local PotionFX = rawget(p6.Controllers.Character, "PotionFX")

        if PotionFX then
            task.spawn(PotionFX.Play, PotionFX)
        end

        p6.Events.Client("Potion"):Fire(true, "Drink", GUID)
    end

    local PotionDrinkConfig = p6.Config.PotionDrinkConfig
    local v6 = p6.PlayerData:Get()

    if p6:WouldRefuse(v6, GUID) then
        p6.Events.Client("Potion"):Fire(true, "Drink", GUID)
    else
        local PotionConfig = p6.Config.PotionConfig
        local v7 = v6 and PotionConfig.PausedWorlds[v6.World]
        local v8 = not v7 and p6:BulkStack(GUID)
        local v9 = v8 and PotionConfig.KeyForItem(v8.Name)
        local v10 = v9 and PotionConfig.Get(v9)

        if v10 then
            p6.UI:Open("BulkOpen", {
                Remote = "Potion",
                Action = "DrinkMany",
                Verb = "Drink",
                GUID = GUID,
                Name = v8.Name,
                Type = v8.Type,
                Seconds = v10.Duration
            })
        else
            local v11 = not v7 and p6:DrinkTrack()

            if v11 then
                n1 += 1

                if connection then
                    connection:Disconnect()
                    connection = nil
                end

                if track and track.IsPlaying then
                    track:Stop(0)
                end

                n1 += 1

                local v12 = n1

                connection = v11:GetMarkerReachedSignal("Drank"):Connect(function() -- line: 106
                    -- upvalues: p6 (copy), GUID (copy), PotionDrinkConfig (copy), v11 (copy), v12 (copy), connection (ref), n1 (ref)
                    if connection then
                        connection:Disconnect()
                        connection = nil
                    end

                    local PotionFX = rawget(p6.Controllers.Character, "PotionFX")

                    if PotionFX then
                        task.spawn(PotionFX.Play, PotionFX)
                    end

                    p6.Events.Client("Potion"):Fire(true, "Drink", GUID)
                    task.delay(math.max(v11.Length - v11.TimePosition - PotionDrinkConfig.FadeOut, 0), function() -- line: 112
                        -- upvalues: PotionDrinkConfig (copy), v11 (copy), v12 (copy), n1 (ref)
                        if v12 == n1 and v11.IsPlaying then
                            v11:Stop(PotionDrinkConfig.FadeOut)
                        end
                    end)
                end)
                v11.Stopped:Once(function() -- line: 118
                    -- upvalues: p6 (copy), GUID (copy), v12 (copy), connection (ref), n1 (ref)
                    if v12 ~= n1 or not connection then
                        return
                    end

                    connection:Disconnect()
                    connection = nil

                    local PotionFX = rawget(p6.Controllers.Character, "PotionFX")

                    if PotionFX then
                        task.spawn(PotionFX.Play, PotionFX)
                    end

                    p6.Events.Client("Potion"):Fire(true, "Drink", GUID)
                end)
                v11:Play(PotionDrinkConfig.FadeIn)
            else
                local PotionFX = rawget(p6.Controllers.Character, "PotionFX")

                if PotionFX then
                    task.spawn(PotionFX.Play, PotionFX)
                end

                p6.Events.Client("Potion"):Fire(true, "Drink", GUID)
            end
        end
    end
end

function t1.OnEquipped(p8) -- line: 128
    local InputGuide = p8.UI:Get("InputGuide")

    if InputGuide then
        InputGuide:Open({
            From = "Potion",
            Action = "drink it",
            ControllerKey = Enum.KeyCode.ButtonR2
        })
    end
end

function t1.OnUnequipped(p9) -- line: 136
    -- upvalues: track (ref), connection (ref), n1 (ref)
    local FadeOut = p9.Config.PotionDrinkConfig.FadeOut

    n1 += 1

    if connection then
        connection:Disconnect()
        connection = nil
    end

    if track and track.IsPlaying then
        track:Stop(FadeOut)
    end

    local InputGuide = p9.UI:Get("InputGuide")

    if InputGuide then
        InputGuide:Dismiss("Potion")
    end
end

return t1
