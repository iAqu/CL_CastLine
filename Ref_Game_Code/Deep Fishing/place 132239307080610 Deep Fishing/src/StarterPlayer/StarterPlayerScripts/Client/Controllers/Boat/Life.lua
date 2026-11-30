-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Sea = require(ReplicatedStorage.Shared.Modules.World.Sea)
local Splash = require(script:FindFirstAncestor("Controllers").Pets.Fishing.Splash)
local t1 = {
    Boats = {},
    SinceSample = 0,
    BobClock = 0,
    Nose = 0,
    LastSpeed = nil,
    Polish = function(p1) -- Polish | line: 18
        return p1.Config.PolishConfig.PE16
    end,
    Watch = function(p2, p3, p4) -- Watch | line: 22
        local v1, v2

        if p2.Boats[p3] then
            v2 = true
        elseif p3:IsA("Model") then
            v1 = p3:FindFirstChild("Hitbox") or p3:WaitForChild("Hitbox", 5)
            v2 = false
        else
            v2 = true
        end

        if not v2 and v1 and v1:IsA("BasePart") and p3.Parent then
            local v3 = p2:Polish()

            p2.Boats[p3] = {
                Speed = 0,
                Model = p3,
                Hitbox = v1,
                Last = v1.Position,
                Born = os.clock(),
                Greeted = not p4,
                K = math.clamp(v1.Size.X / v3.SizeRef, v3.SizeMin, v3.SizeMax)
            }
        end
    end,
    Quiet = function(_, p6) -- Quiet | line: 42
        if p6.Wake then
            p6.Wake.Stop()
            p6.Wake = nil
        end

        if p6.Spray then
            p6.Spray.Stop()
            p6.Spray = nil
        end

        if p6.Hum then
            p6.Hum:Destroy()
            p6.Hum = nil
        end
    end,
    Unwatch = function(p7, p8) -- Unwatch | line: 57
        local v5 = p7.Boats[p8]

        if v5 then
            p7.Boats[p8] = nil
            p7:Quiet(v5)
        end
    end,
    Play = function(p9, p10, p11, p12) -- Play | line: 65
        p9.Modules.Sound.Play({
            Name = p11,
            Parent = p10.Hitbox,
            Volume = p12
        })
    end,
    Greet = function(p13, p14) -- Greet | line: 69
        -- upvalues: Sea (copy), Splash (copy)
        local v6 = p13:Polish()

        p14.Greeted = true

        if os.clock() - p14.Born > v6.ArrivalWindow then
            return
        end

        local HitboxPosition = p14.Hitbox.Position

        if Splash.Folder then
            Splash.Splash(Vector3.new(HitboxPosition.X, Sea.SurfaceY(), HitboxPosition.Z), v6.LaunchSize * p14.K, v6.LaunchStrength)
        end

        p13:Play(p14, v6.Horn, v6.HornVolume)
    end,
    Step = function(p15, p16) -- Step | line: 82
        -- upvalues: SoundService (copy), Sea (copy), Splash (copy)
        local v8 = p15:Polish()
        local CurrentCamera = workspace.CurrentCamera

        p15.SinceSample += p16

        local v9 = p15.SinceSample >= 1 / v8.SampleRate
        local SinceSample = p15.SinceSample

        if v9 then
            p15.SinceSample = 0
        end

        for v10, v11 in pairs(p15.Boats) do
            local Hitbox = v11.Hitbox

            if v10.Parent and Hitbox.Parent then
                local CFrame = Hitbox.CFrame

                if v9 then
                    local v14 = Vector3.new(CFrame.Position.X - v11.Last.X, 0, CFrame.Position.Z - v11.Last.Z)

                    v11.Last = CFrame.Position
                    v11.Speed += (v14.Magnitude / SinceSample - v11.Speed) * v8.SpeedSmooth
                end

                local v15 = CurrentCamera ~= nil and (CurrentCamera.CFrame.Position - CFrame.Position).Magnitude <= v8.Range
                local v16 = p15.Prompts and p15.Prompts[v10]
                local v17 = not (v16 and v16.Visible == false)

                if v8.Enabled and v15 and v17 then
                    if not v11.Greeted then
                        p15:Greet(v11)
                    end

                    local v19 = math.clamp(v11.Speed / v8.FullSpeed, 0, 1)
                    local v20 = Sea.SurfaceY()
                    local v21 = Hitbox.Size.Z / 2
                    local v22 = Vector3.new(CFrame.LookVector.X, 0, CFrame.LookVector.Z)
                    local v23 = if v22.Magnitude > 0.001 then v22.Unit else Vector3.new(0, 0, 1)

                    if v8.WakeFrom <= v19 and Splash.Folder then
                        v11.Wake = v11.Wake or Splash.Wake(v8.WakeSize * v11.K)
                        v11.Spray = v11.Spray or v8.SprayFrom <= v19 and Splash.Spray(v8.SpraySize * v11.K) or nil

                        local v24 = CFrame.Position - v23 * (v21 + v8.SternGap)

                        v11.Wake.Move(Vector3.new(v24.X, v20, v24.Z), -v23)

                        if v11.Spray then
                            local v25 = CFrame.Position + v23 * (v21 - v8.BowInset)

                            v11.Spray.Move(Vector3.new(v25.X, v20 + v8.SprayLift, v25.Z), (v23 + Vector3.new(0, 1, 0) * v8.SprayUp).Unit)
                        end

                        if v19 < v8.SprayFrom and v11.Spray then
                            v11.Spray.Stop()
                            v11.Spray = nil
                        end
                    else
                        if v11.Wake then
                            v11.Wake.Stop()
                            v11.Wake = nil
                        end

                        if v11.Spray then
                            v11.Spray.Stop()
                            v11.Spray = nil
                        end
                    end

                    local v28 = math.clamp((v19 - v8.HumFrom) / (1 - v8.HumFrom), 0, 1)

                    if v28 > 0 and not v11.Hum then
                        local SFX = SoundService:FindFirstChild("SFX")
                        local v29 = SFX and SFX:FindFirstChild(v8.Hum)

                        if v29 and v29:IsA("Sound") then
                            local clone = v29:Clone()

                            clone.Looped = true
                            clone.Volume = 0
                            clone.Parent = Hitbox
                            clone:Play()
                            v11.Hum = clone
                        end
                    end

                    if v11.Hum then
                        v11.Hum.Volume = v8.HumVolume * v28
                        v11.Hum.PlaybackSpeed = v8.HumPitchLow + (v8.HumPitchHigh - v8.HumPitchLow) * v19

                        if v28 <= 0 then
                            v11.Hum:Destroy()
                            v11.Hum = nil
                        end
                    end
                else
                    p15:Quiet(v11)
                end

                continue
            end

            p15:Unwatch(v10)
        end
    end
}

function t1.Bob(p17, p18) -- line: 165
    local PE16Bob = p17.Config.PolishConfig.PE16Bob
    local Drive = p17.Drive

    if PE16Bob.Enabled and Drive and Drive.Hitbox.Parent then
        local v30 = rawget(p17.Controllers.Boat, "Seat") ~= nil
        local v31 = p17.BobWeight or 0
        local v34 = v31 + ((if v30 then 1 else 0) - v31) * (1 - math.exp(p18 * -3))

        if v30 or not (v34 < 0.01) then
            p17.BobWeight = v34

            local Spec = Drive.Spec
            local v35 = if p17.LastSpeed then (Drive.Speed - p17.LastSpeed) / math.max(p18, 0.001) else 0

            p17.LastSpeed = Drive.Speed

            local v37 = math.clamp(v35 / math.max(Spec and Spec.Acceleration or 1, 0.001), 0, 1)

            p17.Nose = p17.Nose + (v37 * PE16Bob.NoseUp - p17.Nose) * (1 - math.exp(-PE16Bob.NoseSmooth * p18))

            local v42 = 1 - math.clamp(math.abs(Drive.Speed) / math.max(Spec and Spec.Speed or 1, 0.001), 0, 1) * PE16Bob.SpeedCalm

            p17.BobClock += p18

            local BobClock = p17.BobClock
            local v45 = math.rad(PE16Bob.Roll) * math.sin(BobClock * PE16Bob.RollRate + PE16Bob.RollPhase) * v42
            local Heading = Drive.Heading

            Heading.CFrame = Heading.CFrame * CFrame.Angles(math.rad(p17.Nose) * v34, 0, v45 * v34)

            local Float = Drive.Float

            Float.Position = Float.Position + Vector3.new(0, PE16Bob.Heave * math.sin(BobClock * PE16Bob.HeaveRate) * v42 * v34, 0)
        else
            p17.BobWeight = 0
            p17.LastSpeed = nil
            p17.Nose = 0
        end
    else
        p17.LastSpeed = nil
        p17.Nose = 0
        p17.BobWeight = 0
    end
end

function t1.Start(p19, p20) -- line: 198
    -- upvalues: RunService (copy), t1 (copy)
    setmetatable(t1, {
        __index = p20
    })

    local Folder = p20.Folder

    if not Folder then
        return
    end

    Folder.ChildAdded:Connect(function(p21) -- line: 204
        -- upvalues: p19 (copy)
        p19:Watch(p21, true)
    end)
    Folder.ChildRemoved:Connect(function(p22) -- line: 207
        -- upvalues: p19 (copy)
        p19:Unwatch(p22)
    end)

    for _, child in ipairs(Folder:GetChildren()) do
        task.spawn(p19.Watch, p19, child)
    end

    RunService.Heartbeat:Connect(function(p23) -- line: 213
        -- upvalues: p19 (copy)
        if next(p19.Boats) then
            p19:Step(p23)
        end
    end)
    RunService.Stepped:Connect(function(_, p25) -- line: 218
        -- upvalues: p19 (copy)
        if p19.Drive then
            p19:Bob(p25)
        end
    end)
end

return t1
