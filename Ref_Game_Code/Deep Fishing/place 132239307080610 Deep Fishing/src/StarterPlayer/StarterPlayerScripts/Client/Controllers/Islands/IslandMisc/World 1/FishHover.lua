-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t2 = {
    {
        Rise = 0.9,
        Period = 4,
        Phase = 0,
        Path = { "BigMouthFish" }
    },
    {
        Rise = 0.7,
        Period = 4.9,
        Phase = 2.2,
        Path = { "MutationDealer", "Rekin" }
    }
}

return {
    Resolve = function(p1, p2) -- Resolve | line: 11
        -- upvalues: t2 (copy)
        p1.Swimmers = {}

        local Interactable = p2:FindFirstChild("Interactable")

        if Interactable then
            for _, v1 in ipairs(t2) do
                local v2 = Interactable

                for _, v3 in ipairs(v1.Path) do
                    v2 = v2 and v2:FindFirstChild(v3)
                end

                local v4 = if v2 and v2:IsA("Model") then v2.PrimaryPart or v2:FindFirstChildWhichIsA("BasePart") else nil

                if v4 then
                    local t3 = {}

                    for _, child in ipairs(v2:GetChildren()) do
                        if child:IsA("Attachment") then
                            table.insert(t3, {
                                Comp = Vector3.new(0, 0, 0),
                                Attachment = child,
                                Local = child.Position
                            })
                        end
                    end

                    table.insert(p1.Swimmers, {
                        Applied = 0,
                        Mesh = v4,
                        Pinned = t3,
                        Base = v4.CFrame,
                        PivotRotationInverse = v2:GetPivot().Rotation:Inverse(),
                        Rise = v1.Rise,
                        Rate = 6.283185307179586 / v1.Period,
                        Phase = v1.Phase
                    })
                end
            end
        end
    end,
    Place = function(_, p4, p5) -- Place | line: 57
        local Mesh = p4.Mesh

        if Mesh.Parent then
            local v5 = p4.Base.Position + Vector3.new(0, p4.Applied, 0)

            if (Mesh.CFrame.Position - v5).Magnitude > 0.001 then
                p4.Base = Mesh.CFrame + Vector3.new(0, -p4.Applied, 0)
            end

            Mesh.CFrame = p4.Base + Vector3.new(0, p5, 0)
            p4.Applied = p5

            local v8 = p4.PivotRotationInverse * Vector3.new(0, -p5, 0)

            for _, v9 in ipairs(p4.Pinned) do
                local Attachment = v9.Attachment

                if Attachment.Parent then
                    if (Attachment.Position - (v9.Local + v9.Comp)).Magnitude > 1E-04 then
                        v9.Local = Attachment.Position - v9.Comp
                    end

                    Attachment.Position = v9.Local + v8
                    v9.Comp = v8
                end
            end
        end
    end,
    Step = function(p6) -- Step | line: 84
        local elapsed = os.clock()

        for _, v10 in ipairs(p6.Swimmers or {}) do
            p6:Place(v10, v10.Rise * math.sin(elapsed * v10.Rate + v10.Phase))
        end
    end,
    Start = function(p7, p8) -- Start | line: 91
        -- upvalues: RunService (copy)
        p7:Stop()
        p7:Resolve(p8)

        if #p7.Swimmers ~= 0 then
            p7.Connection = RunService.Heartbeat:Connect(function() -- line: 98
                -- upvalues: p7 (copy)
                p7:Step()
            end)
        end
    end,
    Stop = function(p9) -- Stop | line: 103
        if p9.Connection then
            p9.Connection:Disconnect()
            p9.Connection = nil
        end

        for _, v12 in ipairs(p9.Swimmers or {}) do
            p9:Place(v12, 0)
        end

        p9.Swimmers = nil
    end
}
