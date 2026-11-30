-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Pivots = {},
    Atmosphere = {
        Density = 0.26,
        Offset = 0.2,
        Glare = 0.3,
        Haze = 1.8,
        Color = Color3.fromRGB(240, 205, 160),
        Decay = Color3.fromRGB(196, 128, 82)
    },
    Lighting = {
        ColorCorrection = {
            Offset = true,
            Saturation = 0.04,
            Brightness = -0.01,
            Contrast = 0.03,
            TintColor = Color3.fromRGB(255, 238, 214)
        }
    },
    Start = function(p1) -- Start | line: 29
        p1:Clean()

        local Autumn = p1.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("Autumn")

        if not Autumn then
            warn(string.format("mutation_event_prefab_missing: %s", "Autumn"))

            return
        end

        local clone = Autumn:Clone()

        clone.Name = "AutumnModel_Client"

        local Pivot = clone:GetPivot()

        p1.Pivots = {
            End = Pivot,
            Initial = Pivot * CFrame.new(0, 40, 0)
        }
        p1:BeginStage("Autumn", clone)
        clone:PivotTo(p1.Pivots.Initial)
        clone.Parent = workspace
        p1:AddInstance(clone)
        p1:SetModelParticles(clone, true)
        p1:TweenModel(clone, p1.Pivots.End, 3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        p1:RefreshLighting(4)
    end,
    End = function(p2) -- End | line: 58
        p2:FinishStage("Autumn")

        local AutumnModel_Client = workspace:FindFirstChild("AutumnModel_Client")

        if AutumnModel_Client then
            p2:SetModelParticles(AutumnModel_Client, false)
        end

        p2:Task(task.delay(4, function() -- line: 66
            -- upvalues: p2 (copy)
            p2:RefreshLighting(4)
        end))
        p2:Task(task.delay(11, function() -- line: 70
            -- upvalues: p2 (copy)
            p2:Clean()
        end))
    end
}
