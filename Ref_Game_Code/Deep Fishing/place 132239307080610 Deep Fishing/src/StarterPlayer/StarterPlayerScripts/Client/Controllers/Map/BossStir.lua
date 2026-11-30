-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")

return {
    Seen = setmetatable({}, {
        __mode = "k"
    }),
    Primed = false,
    BucketShown = false,
    StungAt = (-1e999),
    Dip = false,
    Warned = false,
    Check = function(p1) -- Check | line: 23
        local W06, W13 = p1.Config.PolishConfig.W06, p1.Config.PolishConfig.W13
        local Map = p1.Controllers.Map
        local BossEvent = rawget(Map, "BossEvent")
        local v1 = BossEvent and rawget(BossEvent, "Views")

        if type(v1) == "table" then
            for v2, v3 in pairs(v1) do
                if type(v3) == "table" and not p1.Seen[v3] then
                    p1.Seen[v3] = true

                    if p1.Primed and v3.Loud and (W06.Enabled or W13.Enabled) and p1.Config.BossEventConfig.ShownHere(v2) == true then
                        local Center = BossEvent.Center
                        local ok, result = pcall(Center, BossEvent, v3)

                        if not ok or typeof(result) ~= "Vector3" then
                            result = nil
                        end

                        p1:Rise(result)
                    end
                end
            end
        end

        local GiantBucket = rawget(Map, "GiantBucket")
        local v4 = GiantBucket ~= nil and GiantBucket.BucketShown == true

        if v4 and not p1.BucketShown and p1.Primed then
            local v5 = GiantBucket.Bucket and GiantBucket.Bucket.Model

            if v5 and v5.Parent then
                p1:Look(v5:GetPivot().Position)
            end
        end

        p1.BucketShown = v4
        p1.Primed = true
    end,
    Look = function(p2, p3) -- Look | line: 53
        local W06 = p2.Config.PolishConfig.W06
        local NpcLife = rawget(p2.Controllers.Map, "NpcLife")

        if W06.Enabled and NpcLife then
            NpcLife:LookAt(p3, W06.Seconds, W06.Range)
        end
    end,
    Rise = function(p4, p5) -- Rise | line: 61
        if p5 then
            p4:Look(p5)
        end

        local W13 = p4.Config.PolishConfig.W13

        if not W13.Enabled or os.clock() - p4.StungAt < W13.Gap then
            return
        end

        p4.StungAt = os.clock()
        p4.Modules.Sound.Play({
            Name = W13.Sting,
            Volume = W13.Volume
        })
        p4:DipMusic()
    end,
    DipMusic = function(p6) -- DipMusic | line: 77
        -- upvalues: SoundService (copy), TweenService (copy)
        local W13 = p6.Config.PolishConfig.W13
        local Music = SoundService:FindFirstChild("Music")

        if not p6.Dip and Music and Music:IsA("SoundGroup") then
            local EqualizerSoundEffect = Instance.new("EqualizerSoundEffect")

            EqualizerSoundEffect.Name = "BossDip"
            EqualizerSoundEffect.LowGain = 0
            EqualizerSoundEffect.MidGain = 0
            EqualizerSoundEffect.HighGain = 0
            EqualizerSoundEffect.Parent = Music
            p6.Dip = EqualizerSoundEffect
            EqualizerSoundEffect.Destroying:Once(function() -- line: 89
                -- upvalues: p6 (copy), EqualizerSoundEffect (copy)
                if p6.Dip == EqualizerSoundEffect then
                    p6.Dip = false
                end
            end)
            TweenService:Create(EqualizerSoundEffect, TweenInfo.new(W13.DipIn, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                LowGain = -W13.DipDb,
                MidGain = -W13.DipDb,
                HighGain = -W13.DipDb
            }):Play()
            task.delay(W13.DipIn + W13.DipHold, function() -- line: 96
                -- upvalues: p6 (copy), W13 (copy), EqualizerSoundEffect (copy), TweenService (copy)
                local tween = TweenService:Create(EqualizerSoundEffect, TweenInfo.new(W13.DipOut, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    LowGain = 0,
                    MidGain = 0,
                    HighGain = 0
                })

                tween.Completed:Connect(function() -- line: 99
                    -- upvalues: p6 (copy), EqualizerSoundEffect (copy)
                    EqualizerSoundEffect:Destroy()

                    if p6.Dip == EqualizerSoundEffect then
                        p6.Dip = false
                    end
                end)
                tween:Play()
            end)
        end
    end,
    Init = function(p7) -- Init | line: 109
        task.spawn(function() -- line: 110
            -- upvalues: p7 (copy)
            while true do
                task.wait(0.5)

                local Check = p7.Check
                local ok, result = pcall(Check, p7)

                if not ok and not p7.Warned then
                    p7.Warned = true
                    warn(string.format("[BossStir] %s", (tostring(result))))
                end
            end
        end)
    end
}
