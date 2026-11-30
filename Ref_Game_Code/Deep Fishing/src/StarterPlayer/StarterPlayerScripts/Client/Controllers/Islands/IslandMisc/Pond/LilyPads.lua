-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t2 = {
    "Terrain",
    "Pond",
    "LilyPads"
}

return {
    Stop = function(p1) -- Stop | line: 16
        if p1.Connection then
            p1.Connection:Disconnect()
            p1.Connection = nil
        end

        for _, v1 in ipairs(p1.Pads or {}) do
            if v1.Instance.Parent then
                v1.Instance:PivotTo(v1.Base)
            end
        end

        p1.Pads = nil
    end,
    Start = function(p2, p3) -- Start | line: 29
        -- upvalues: RunService (copy), t2 (copy)
        p2:Stop()

        local v2 = p3

        for _, v3 in ipairs(t2) do
            v2 = v2 and v2:FindFirstChild(v3)
        end

        if not v2 then
            return
        end

        p2.Pads = {}

        for _, child in ipairs(v2:GetChildren()) do
            if child:IsA("Model") or child:IsA("BasePart") then
                local Pivot = child:GetPivot()
                local Position = if child:IsA("Model") then child:GetBoundingBox().Position else child.Position
                local v4 = Pivot.Rotation + Position

                table.insert(p2.Pads, {
                    Instance = child,
                    Base = Pivot,
                    Center = v4,
                    PivotFromCenter = v4:ToObjectSpace(Pivot),
                    Phase = math.random() * 6.2832,
                    Jitter = 0.85 + math.random() * 0.3
                })
            end
        end

        if #p2.Pads == 0 then
            p2.Pads = nil
        else
            local elapsed = os.clock()

            p2.Connection = RunService.Heartbeat:Connect(function() -- line: 62
                -- upvalues: p2 (copy), elapsed (copy)
                local CurrentCamera = workspace.CurrentCamera

                if not CurrentCamera then
                    return
                end

                local CFramePosition, LookVector = CurrentCamera.CFrame.Position, CurrentCamera.CFrame.LookVector
                local v5 = os.clock() - elapsed

                for _, v6 in ipairs(p2.Pads) do
                    local v7 = v6.Center.Position - CFramePosition
                    local Magnitude = v7.Magnitude

                    if Magnitude <= 250 and (Magnitude <= 20 or v7.Unit:Dot(LookVector) >= 0.3) and v6.Instance.Parent then
                        local v9 = math.sin(v5 * 1.2 * v6.Jitter + v6.Phase) * 0.25
                        local v12 = math.rad(math.sin(v5 * 0.8 * v6.Jitter + v6.Phase) * 2.5)
                        local v15 = math.rad(math.cos(v5 * 0.95 * v6.Jitter + v6.Phase) * 2.5)

                        v6.Instance:PivotTo(v6.Center * CFrame.new(0, v9, 0) * CFrame.Angles(v15, 0, v12) * v6.PivotFromCenter)
                    end
                end
            end)
        end
    end
}
