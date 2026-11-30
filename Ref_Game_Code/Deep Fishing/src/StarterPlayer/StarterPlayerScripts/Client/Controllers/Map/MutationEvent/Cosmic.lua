-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Pivots = {},
    Atmosphere = {
        Density = 0.22,
        Offset = 0.1,
        Glare = 0,
        Haze = 0.3,
        Color = Color3.fromRGB(165, 150, 230),
        Decay = Color3.fromRGB(105, 85, 170)
    },
    NightClock = 17,
    Lighting = {
        ColorCorrection = {
            Offset = true,
            Saturation = -0.15,
            Brightness = 0.04,
            Contrast = -0.02,
            TintColor = Color3.fromRGB(178, 190, 255)
        },
        Bloom = {
            Intensity = 0.4,
            Size = 26,
            Threshold = 1.3
        },
        Lighting = {
            Ambient = Color3.fromRGB(150, 145, 205)
        }
    },
    Start = function(p1) -- Start | line: 80
        p1:Clean()
        p1.Sky = nil

        local Cosmic = p1.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("Cosmic")

        if not Cosmic then
            warn(string.format("mutation_event_prefab_missing: %s", "Cosmic"))

            return
        end

        local clone = Cosmic:Clone()

        clone.Name = "CosmicModel_Client"

        local v1 = p1:TakeSky(clone)

        if v1 then
            p1.Sky = v1
            p1:AddInstance(v1)
        end

        p1:TakeBody(clone, "GalaxyBody")
        p1:BeginStage("Cosmic", clone)

        local Pivot = clone:GetPivot()

        p1.Pivots = {
            End = Pivot,
            Initial = Pivot * CFrame.new(0, 60, 0)
        }
        clone:PivotTo(p1.Pivots.Initial)
        clone.Parent = workspace
        p1:AddInstance(clone)
        p1:SetModelParticles(clone, true)
        p1:AttachBodies()
        p1:TweenModel(clone, p1.Pivots.End, 2.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        p1:RefreshLighting(3)
        p1:RefreshSky()
        p1:SetNight(true, true)
    end,
    SetNight = function(p2, p3, p4) -- SetNight | line: 133
        local DayNight = p2.DayNight

        if DayNight and DayNight.SetForcedNight then
            DayNight:SetForcedNight(p3 and p2:IsPrimary("Cosmic"), p4, "Cosmic", 17)
        end
    end,
    End = function(p5) -- End | line: 140
        p5:FinishStage("Cosmic")

        local CosmicModel_Client = workspace:FindFirstChild("CosmicModel_Client")

        if CosmicModel_Client then
            p5:SetModelParticles(CosmicModel_Client, false)
            p5:Task(task.delay(4, function() -- line: 148
                -- upvalues: p5 (copy), CosmicModel_Client (copy)
                if CosmicModel_Client.Parent then
                    p5:TweenModel(CosmicModel_Client, p5.Pivots.Initial, 1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                end
            end))
        end

        p5:SetBodyParticles(false)
        p5:Task(task.delay(3, function() -- line: 157
            -- upvalues: p5 (copy)
            p5.Sky = nil
            p5:RefreshSky()
            p5:RefreshLighting(3)
            p5:SetNight(false)
        end))
        p5:Task(task.delay(5.5, function() -- line: 172
            -- upvalues: p5 (copy)
            p5:Clean()
        end))
    end
}
