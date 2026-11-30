-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local v1 = Color3.fromRGB(22, 34, 40)
local v2 = Color3.fromRGB(70, 255, 190)
local t1 = {
    38, 62
}
local v3 = Color3.fromRGB(196, 255, 226)
local v4 = Random.new()

local function between(p1) -- line: 49
    -- upvalues: v4 (copy)
    return v4:NextNumber(p1[1], p1[2])
end

return {
    Running = false,
    WaterOn = false,
    TollGrade = false,
    Sky = false,
    Atmosphere = {
        Density = 0.28,
        Offset = 0.14,
        Glare = 0,
        Haze = 1.6,
        Color = Color3.fromRGB(124, 104, 160),
        Decay = Color3.fromRGB(54, 120, 106)
    },
    NightClock = 20.4,
    Lighting = {
        ColorCorrection = {
            Offset = true,
            Saturation = -0.06,
            Brightness = -0.02,
            Contrast = 0.06,
            TintColor = Color3.fromRGB(228, 224, 250)
        },
        Bloom = {
            Intensity = 0.35,
            Size = 24,
            Threshold = 1.3
        },
        Lighting = {
            Ambient = Color3.fromRGB(136, 140, 176)
        }
    },
    WaterZones = function(p2) -- WaterZones | line: 94
        local v5 = p2.Controllers and p2.Controllers.ThrowCinematic

        return v5 and v5.Sub and v5.Sub.WaterZones
    end,
    TintWater = function(p3, p4, p5) -- TintWater | line: 99
        -- upvalues: v1 (copy), v2 (copy)
        local v6 = p3:WaterZones()

        if v6 then
            if p4 then
                v6:SetOverlay(v1, p5, Enum.EasingDirection.Out, {
                    Strength = 0.88,
                    TextureColor = v2
                })
            elseif v6.Overlay and v6.Overlay.Color == v1 then
                v6:SetOverlay(nil, p5, Enum.EasingDirection.InOut)
            end
        end
    end,
    SetNight = function(p6, p7, p8) -- SetNight | line: 112
        local DayNight = p6.DayNight

        if DayNight and DayNight.SetForcedNight then
            DayNight:SetForcedNight(p7 and p6:IsPrimary("Cursed"), p8, "Cursed", 20.4)
        end
    end,
    Toll = function(p9) -- Toll | line: 119
        -- upvalues: SoundService (copy), TweenService (copy)
        if p9:CutsceneActive() then
            return
        end

        local Cursed = p9:Intensity("Cursed")
        local Mutations = SoundService:FindFirstChild("Mutations")
        local CursedToll = Mutations and Mutations:FindFirstChild("CursedToll")

        if CursedToll and CursedToll:IsA("Sound") then
            local clone = CursedToll:Clone()

            clone.Volume = CursedToll.Volume * (0.5 + 0.5 * Cursed)
            clone.Parent = SoundService
            clone:Play()
            p9:AddInstance(clone)
            task.delay(clone.PlaybackRegion.Max - clone.PlaybackRegion.Min + 0.5, function() -- line: 134
                -- upvalues: clone (copy)
                if clone.Parent then
                    clone:Destroy()
                end
            end)
        end

        local TollGrade = p9.TollGrade

        if not TollGrade then
            return
        end

        local v7 = 0.06 * Cursed * (if p9:Submerged() then 0.4 else 1)

        TollGrade.Brightness = 0
        TweenService:Create(TollGrade, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = v7
        }):Play()
        task.delay(0.35, function() -- line: 148
            -- upvalues: TollGrade (copy), TweenService (copy)
            if TollGrade.Parent then
                TweenService:Create(TollGrade, TweenInfo.new(2.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Brightness = 0
                }):Play()
            end
        end)
    end,
    Step = function(p10) -- Step | line: 155
        -- upvalues: t1 (copy), v4 (copy)
        if p10.Running then
            local elapsed = os.clock()

            if p10.NextSurvey <= elapsed then
                p10.NextSurvey = elapsed + 3

                local Cursed = p10:IsPrimary("Cursed")
                local v8 = p10:WaterZones()

                if Cursed ~= p10.WaterOn or Cursed and v8 and not v8.Overlay then
                    p10.WaterOn = Cursed
                    p10:TintWater(Cursed, 2)
                end
            end

            if not (p10.NextToll <= elapsed) then
                return
            end

            local v9 = if p10:IsPrimary("Cursed") then 1 else p10.Config.EventPerformanceConfig.Stack.MomentStretch

            p10.NextToll = elapsed + v4:NextNumber(t1[1], t1[2]) * v9
            p10:Toll()
        end
    end,
    Start = function(p11) -- Start | line: 178
        -- upvalues: RunService (copy), Lighting (copy), t1 (copy), v3 (copy), v4 (copy)
        p11:Clean()
        p11.Running = false
        p11.Sky = false

        local Cursed = p11.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("Cursed")

        if not Cursed then
            warn(string.format("mutation_event_prefab_missing: %s", "Cursed"))

            return
        end

        local clone = Cursed:Clone()

        clone.Name = "CursedModel_Client"

        local v10 = p11:TakeSky(clone)

        if v10 then
            p11.Sky = v10
            p11:AddInstance(v10)
        end

        p11:TakeBody(clone, "CursedBody")
        p11:BeginStage("Cursed", clone)
        clone.Parent = workspace
        p11:AddInstance(clone)
        p11:SetModelParticles(clone, true)
        p11:AttachBodies()

        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect")

        ColorCorrectionEffect.Name = "CursedToll"
        ColorCorrectionEffect.Brightness = 0
        ColorCorrectionEffect.TintColor = v3
        ColorCorrectionEffect.Parent = Lighting
        p11.TollGrade = ColorCorrectionEffect
        p11:AddInstance(ColorCorrectionEffect)
        p11:RefreshLighting(3)
        p11:RefreshSky()
        p11:SetNight(true, true)
        p11.WaterOn = p11:IsPrimary("Cursed")

        if p11.WaterOn then
            p11:TintWater(true, 2.5)
        end

        p11.Running = true
        p11.NextSurvey = 0
        p11.NextToll = os.clock() + (if p11.Primed == true then 3.2 else v4:NextNumber(t1[1], t1[2]) * 0.5)
        p11:Connect(RunService.Heartbeat, function() -- line: 231
            -- upvalues: p11 (copy)
            p11:Step()
        end)
    end,
    End = function(p12) -- End | line: 236
        p12.Running = false
        p12:FinishStage("Cursed")

        local CursedModel_Client = workspace:FindFirstChild("CursedModel_Client")

        if CursedModel_Client then
            p12:SetModelParticles(CursedModel_Client, false)
        end

        p12:SetBodyParticles(false)

        local WaterOn = p12.WaterOn

        p12.WaterOn = false

        if WaterOn then
            p12:TintWater(false, 3)
        end

        p12:Task(task.delay(3, function() -- line: 255
            -- upvalues: p12 (copy)
            p12.Sky = false
            p12:RefreshSky()
            p12:RefreshLighting(3)
            p12:SetNight(false)
        end))
        p12:Task(task.delay(5.5, function() -- line: 265
            -- upvalues: p12 (copy)
            p12.TollGrade = false
            p12:Clean()
        end))
    end
}
