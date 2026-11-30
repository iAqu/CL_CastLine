-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Pivots = {},
    Atmosphere = {
        Density = 0.3,
        Offset = 0.32,
        Glare = 0.15,
        Haze = 1.8,
        Color = Color3.fromRGB(225, 236, 250),
        Decay = Color3.fromRGB(165, 190, 225)
    },
    Lighting = {
        ColorCorrection = {
            Offset = true,
            Saturation = -0.12,
            Brightness = 0.03,
            Contrast = 0.02,
            TintColor = Color3.fromRGB(232, 242, 255)
        }
    },
    Start = function(p1) -- Start | line: 39
        p1:Clean()

        local Blizzard = p1.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("Blizzard")

        if not Blizzard then
            warn(string.format("mutation_event_prefab_missing: %s", "Blizzard"))

            return
        end

        local clone = Blizzard:Clone()

        clone.Name = "BlizzardModel_Client"
        p1:BeginStage("Blizzard", clone)

        local Pivot = clone:GetPivot()

        p1.Pivots = {
            End = Pivot,
            Initial = Pivot * CFrame.new(0, 60, 0)
        }
        clone:PivotTo(p1.Pivots.Initial)
        clone.Parent = workspace
        p1:AddInstance(clone)
        p1:SetModelParticles(clone, true)
        p1:TweenModel(clone, p1.Pivots.End, 2.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        p1:RefreshLighting(3)
    end,
    End = function(p2) -- End | line: 69
        p2:FinishStage("Blizzard")

        local BlizzardModel_Client = workspace:FindFirstChild("BlizzardModel_Client")

        if BlizzardModel_Client then
            p2:SetModelParticles(BlizzardModel_Client, false)
            p2:Task(task.delay(4, function() -- line: 77
                -- upvalues: p2 (copy), BlizzardModel_Client (copy)
                if BlizzardModel_Client.Parent then
                    p2:TweenModel(BlizzardModel_Client, p2.Pivots.Initial, 1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                end
            end))
        end

        p2:Task(task.delay(3, function() -- line: 84
            -- upvalues: p2 (copy)
            p2:RefreshLighting(3)
        end))
        p2:Task(task.delay(5.5, function() -- line: 89
            -- upvalues: p2 (copy)
            p2:Clean()
        end))
    end
}
