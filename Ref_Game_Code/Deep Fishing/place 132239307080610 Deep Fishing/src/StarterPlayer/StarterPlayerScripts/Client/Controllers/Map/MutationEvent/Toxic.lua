-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")

return {
    Beams = {},
    Atmosphere = {
        Density = 0.26,
        Offset = 0.18,
        Glare = 0,
        Haze = 1.8,
        Color = Color3.fromRGB(175, 215, 110),
        Decay = Color3.fromRGB(80, 130, 35)
    },
    Lighting = {
        ColorCorrection = {
            Offset = true,
            Saturation = -0.02,
            Brightness = -0.02,
            Contrast = 0.02,
            TintColor = Color3.fromRGB(242, 252, 230)
        }
    },
    SetBeamAlpha = function(p1, p2) -- SetBeamAlpha | line: 48
        for v1, v2 in pairs(p1.Beams) do
            if v1.Parent then
                local t2 = {}

                for _, v3 in ipairs(v2.Keypoints) do
                    table.insert(t2, NumberSequenceKeypoint.new(v3.Time, 1 + (v3.Value - 1) * p2, v3.Envelope * p2))
                end

                v1.Transparency = NumberSequence.new(t2)
            end
        end
    end,
    FadeBeams = function(p3, p4, p5) -- FadeBeams | line: 61
        -- upvalues: TweenService (copy)
        if p3.BeamDriver then
            p3.BeamDriver:Destroy()
        end

        local NumberValue = Instance.new("NumberValue")

        NumberValue.Value = p3.BeamAlpha or 0
        p3.BeamDriver = NumberValue
        p3:AddInstance(NumberValue)
        p3:Connect(NumberValue.Changed, function(p6) -- line: 72
            -- upvalues: p3 (copy)
            p3.BeamAlpha = p6
            p3:SetBeamAlpha(p6)
        end)
        TweenService:Create(NumberValue, TweenInfo.new(p5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            Value = p4
        }):Play()
    end,
    Start = function(p7) -- Start | line: 82
        p7:Clean()

        local Toxic = p7.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("Toxic")

        if not Toxic then
            warn(string.format("mutation_event_prefab_missing: %s", "Toxic"))

            return
        end

        local clone = Toxic:Clone()

        clone.Name = "ToxicModel_Client"

        local v6 = clone:FindFirstChild("Ground", true)

        if v6 and v6.Parent ~= clone then
            v6.Parent = clone
        end

        p7:BeginStage("Toxic", clone)
        p7.Beams = {}

        for _, descendant in ipairs(clone:GetDescendants()) do
            if descendant:IsA("Beam") then
                p7.Beams[descendant] = descendant.Transparency
            end
        end

        p7.BeamDriver = nil
        p7.BeamAlpha = 0
        p7:SetBeamAlpha(0)
        clone.Parent = workspace
        p7:AddInstance(clone)
        p7:SetModelParticles(clone, true)
        p7:FadeBeams(1, 2.5)
        p7:RefreshLighting(3)
    end,
    End = function(p8) -- End | line: 125
        p8:FinishStage("Toxic")

        local ToxicModel_Client = workspace:FindFirstChild("ToxicModel_Client")

        if ToxicModel_Client then
            p8:SetModelParticles(ToxicModel_Client, false)
            p8:FadeBeams(0, 4)
        end

        p8:Task(task.delay(3, function() -- line: 136
            -- upvalues: p8 (copy)
            p8:RefreshLighting(3)
        end))
        p8:Task(task.delay(5.5, function() -- line: 141
            -- upvalues: p8 (copy)
            p8:Clean()
        end))
    end
}
