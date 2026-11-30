-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local SFXFolder = require(game.ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local Sea = require(game.ReplicatedStorage.Shared.Modules.World.Sea)
local t1 = {
    Pivots = {},
    Running = false
}

local function forget(p1, p2) -- line: 60
    local v1 = table.find(p1, p2)

    if v1 then
        table.remove(p1, v1)
    end
end

function t1.ForgetFinished(p3) -- line: 67
    for i = #p3.Threads, 1, -1 do
        if coroutine.status(p3.Threads[i]) == "dead" then
            table.remove(p3.Threads, i)
        end
    end
end

t1.Atmosphere = {
    Density = 0.3,
    Offset = 0.15,
    Glare = 0,
    Haze = 2.8,
    Color = Color3.fromRGB(96, 104, 124),
    Decay = Color3.fromRGB(42, 46, 62)
}
t1.Lighting = {
    ColorCorrection = {
        Offset = true,
        Saturation = -0.1,
        Brightness = -0.08,
        Contrast = 0.08,
        TintColor = Color3.fromRGB(236, 240, 252)
    }
}

function t1.EmitStrike(p4, p5) -- line: 103
    for _, descendant in ipairs(p5:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local EmitCount = descendant:GetAttribute("EmitCount")
            local v2 = EmitCount

            if typeof(EmitCount) ~= "number" then
                v2 = 1
                EmitCount = 1
            end

            local EmitDelay = descendant:GetAttribute("EmitDelay")

            if typeof(EmitDelay) == "number" and EmitDelay > 0 then
                p4:Task(task.delay(EmitDelay, function() -- line: 114
                    -- upvalues: descendant (copy), v2 (ref)
                    descendant:Emit(v2)
                end))
            else
                descendant:Emit(EmitCount)
            end
        end
    end
end

function t1.PlayBoltSound(p6, p7, p8) -- line: 125
    -- upvalues: SoundService (copy), SFXFolder (copy)
    local v4 = p7:FindFirstChildWhichIsA("Sound", true)

    if not v4 then
        v4 = Instance.new("Sound")
        v4.SoundId = "rbxassetid://128355632799090"
        v4.Volume = 0.6
    end

    if not v4.SoundGroup then
        v4.SoundGroup = SoundService:FindFirstChild("SFX")
    end

    v4.RollOffMode = Enum.RollOffMode.InverseTapered
    v4.RollOffMinDistance = 25
    v4.RollOffMaxDistance = 220

    local Part = Instance.new("Part")

    Part.Name = "ThunderBoltSound_Client"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.Transparency = 1
    Part.Size = Vector3.new(1, 1, 1)
    Part.CFrame = CFrame.new(p8)
    Part.Parent = SFXFolder()
    v4.Parent = Part
    p6:AddInstance(Part)
    v4:Play()
    v4.Ended:Once(function() -- line: 158
        -- upvalues: p6 (copy), Part (copy)
        Part:Destroy()

        local Instances = p6.Instances
        local v5 = table.find(Instances, Part)

        if v5 then
            table.remove(Instances, v5)
        end
    end)
    p6:Task(task.delay(15, function() -- line: 163
        -- upvalues: p6 (copy), Part (copy)
        Part:Destroy()

        local Instances = p6.Instances
        local v6 = table.find(Instances, Part)

        if v6 then
            table.remove(Instances, v6)
        end
    end))
end

function t1.FlashPeak(p9) -- line: 169
    -- upvalues: Sea (copy)
    if p9:CutsceneActive() then
        return 0
    end

    local v7 = 0.3 * p9:Intensity("Thunder")
    local CurrentCamera = workspace.CurrentCamera

    if not (CurrentCamera and CurrentCamera.CFrame.Position.Y < Sea.SurfaceY()) then
        return v7
    end

    return v7 * 0.35
end

function t1.Flash(p10) -- line: 182
    -- upvalues: TweenService (copy), Lighting (copy)
    local v8 = p10:FlashPeak()

    if v8 <= 0 then
        return
    end

    local FlashEffect = p10.FlashEffect

    if not (FlashEffect and FlashEffect.Parent) then
        FlashEffect = Instance.new("ColorCorrectionEffect")
        FlashEffect.Name = "ThunderFlash"
        FlashEffect.Brightness = 0
        FlashEffect.Parent = Lighting
        p10.FlashEffect = FlashEffect
        p10:AddInstance(FlashEffect)
    end

    TweenService:Create(FlashEffect, TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = v8
    }):Play()
    p10:Task(task.delay(0.05, function() -- line: 203
        -- upvalues: FlashEffect (ref), TweenService (copy)
        if FlashEffect.Parent then
            TweenService:Create(FlashEffect, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play()
        end
    end))
end

function t1.Strike(p11) -- line: 215
    if p11.StrikeTemplate then
        p11:ForgetFinished()

        local clone = p11.StrikeTemplate:Clone()

        clone.Position = (Vector3.new(-1405.23, 36.516, 113.317)):Lerp(Vector3.new(-1191.48, 36.516, 113.317), math.random())
        clone.Parent = workspace
        p11:AddInstance(clone)
        p11:EmitStrike(clone)
        p11:PlayBoltSound(clone, clone.Position)
        p11:Flash()
        p11:Task(task.delay(2, function() -- line: 231
            -- upvalues: p11 (copy), clone (copy)
            clone:Destroy()

            local Instances = p11.Instances
            local v9 = table.find(Instances, clone)

            if v9 then
                table.remove(Instances, v9)
            end
        end))
    end
end

function t1.Start(p12) -- line: 237
    p12:Clean()

    local Thunder = p12.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("Thunder")

    if not Thunder then
        warn(string.format("mutation_event_prefab_missing: %s", "Thunder"))

        return
    end

    local clone = Thunder:Clone()

    clone.Name = "ThunderModel_Client"

    local Pivot = clone:GetPivot()

    p12.Pivots = {
        End = Pivot,
        Initial = Pivot * CFrame.new(0, 60, 0)
    }

    local ThunderStrike = clone:FindFirstChild("ThunderStrike")

    if ThunderStrike then
        p12.StrikeTemplate = ThunderStrike:Clone()
        p12.StrikeTemplate.Anchored = true
        p12:AddInstance(p12.StrikeTemplate)
        ThunderStrike:Destroy()
    end

    local ThunderBolt = clone:FindFirstChild("ThunderBolt")

    if ThunderBolt then
        ThunderBolt:Destroy()
    end

    p12:BeginStage("Thunder", clone)
    clone:PivotTo(p12.Pivots.Initial)
    clone.Parent = workspace
    p12:AddInstance(clone)
    p12:SetModelParticles(clone, true)
    p12:TweenModel(clone, p12.Pivots.End, 2.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    p12:RefreshLighting(3)

    if p12.StrikeTemplate then
        p12.Running = true
        p12:Task(task.spawn(function() -- line: 296
            -- upvalues: p12 (copy)
            while true do
                if p12.Running then
                    task.wait(10)

                    if p12.Running then
                        p12:Strike()
                        continue
                    end
                end

                break
            end
        end))

        return
    end

    warn(string.format("thunder_strikes_disabled: %s missing from the prefab", "ThunderStrike"))
end

function t1.End(p13) -- line: 307
    p13:FinishStage("Thunder")
    p13.Running = false

    local ThunderModel_Client = workspace:FindFirstChild("ThunderModel_Client")

    if ThunderModel_Client then
        p13:SetModelParticles(ThunderModel_Client, false)
        p13:Task(task.delay(4, function() -- line: 318
            -- upvalues: p13 (copy), ThunderModel_Client (copy)
            if ThunderModel_Client.Parent then
                p13:TweenModel(ThunderModel_Client, p13.Pivots.Initial, 1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            end
        end))
    end

    p13:Task(task.delay(3, function() -- line: 325
        -- upvalues: p13 (copy)
        p13:RefreshLighting(3)
    end))
    p13:Task(task.delay(5.5, function() -- line: 330
        -- upvalues: p13 (copy)
        p13:Clean()
    end))
end

return t1
