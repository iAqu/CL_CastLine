-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

return {
    Pivots = {},
    Atmosphere = {
        Density = 0.26,
        Offset = 0.25,
        Glare = 0,
        Haze = 1.4,
        Color = Color3.fromRGB(190, 205, 222),
        Decay = Color3.fromRGB(110, 128, 150)
    },
    Lighting = {
        ColorCorrection = {
            Offset = true,
            Saturation = -0.1,
            Brightness = -0.03,
            Contrast = 0.02,
            TintColor = Color3.fromRGB(245, 247, 252)
        }
    },
    Start = function(p1) -- Start | line: 40
        p1:Clean()

        local Rain = p1.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("Rain")

        if not Rain then
            warn(string.format("mutation_event_prefab_missing: %s", "Rain"))

            return
        end

        local clone = Rain:Clone()

        clone.Name = "RainModel_Client"
        p1:TakeBody(clone, "RainBody")
        p1:BeginStage("Rain", clone)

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
    end,
    End = function(p2) -- End | line: 75
        p2:FinishStage("Rain")

        local RainModel_Client = workspace:FindFirstChild("RainModel_Client")

        if RainModel_Client then
            p2:SetModelParticles(RainModel_Client, false)
            p2:Task(task.delay(4, function() -- line: 83
                -- upvalues: p2 (copy), RainModel_Client (copy)
                if RainModel_Client.Parent then
                    p2:TweenModel(RainModel_Client, p2.Pivots.Initial, 1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
                end
            end))
        end

        p2:SetBodyParticles(false)
        p2:Task(task.delay(3, function() -- line: 92
            -- upvalues: p2 (copy)
            p2:RefreshLighting(3)
        end))
        p2:Task(task.delay(5.5, function() -- line: 97
            -- upvalues: p2 (copy)
            p2:Clean()
        end))
    end
}
