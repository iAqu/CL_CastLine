-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

return {
    Angle = 0,
    Settled = false,
    Step = function(p1, p2) -- Step | line: 41
        -- upvalues: Players (copy)
        local Decal = p1.Decal

        if not Decal or not Decal.Parent then
            p1:Detach()

            return
        end

        local Character = Players.LocalPlayer.Character
        local v1 = Character and Character.PrimaryPart

        if v1 then
            local v2 = v1.Position - p1.Origin
            local v4 = math.sqrt(v2.X * v2.X + v2.Z * v2.Z)
            local v6 = math.clamp((38 - v4) / 22, 0, 1)
            local v7 = v6 * v6 * (3 - v6 * 2)

            if v7 <= 0 then
                if not p1.Settled then
                    p1.Settled = true
                    p1.Painted = 1
                    Decal.Transparency = 1
                end
            else
                p1.Settled = false

                local v9 = math.clamp((5 - v4) / 5, 0, 1)
                local v10 = v9 * v9 * (3 - v9 * 2)
                local v11 = v7 * 7.5 + 1.5 + v10 * 6

                p1.Angle = (p1.Angle + v11 * p2) % 360
                Decal.Rotation = p1.Angle

                local v12 = 1 - (1 - p1.Base) * v7

                if v12 ~= p1.Painted then
                    p1.Painted = v12
                    Decal.Transparency = v12
                end
            end
        end
    end,
    SetActive = function(p3, p4) -- SetActive | line: 96
        -- upvalues: RunService (copy)
        if p4 ~= (p3.Connection ~= nil) then
            if p4 then
                p3.Connection = RunService.Heartbeat:Connect(function(p5) -- line: 114
                    -- upvalues: p3 (copy)
                    p3:Step(p5)
                end)
            else
                p3.Connection:Disconnect()
                p3.Connection = nil
            end
        end
    end,
    Detach = function(p6) -- Detach | line: 119
        p6:SetActive(false)
        p6.Decal = nil
    end,
    Attach = function(p7, p8) -- Attach | line: 124
        local SpawnLocation = p8:FindFirstChild("SpawnLocation")
        local v13, v14

        if SpawnLocation then
            v13 = SpawnLocation:FindFirstChildWhichIsA("Decal")

            if SpawnLocation:IsA("BasePart") and v13 then
                if v13 ~= p7.BaseSource then
                    p7.Base = v13.Transparency
                    p7.BaseSource = v13
                end

                v14 = false
            else
                v14 = true
            end
        else
            v13 = SpawnLocation
            v14 = true
        end

        if v14 then
            p7:Detach()

            return
        end

        p7.Decal = v13
        p7.Origin = SpawnLocation.Position
        p7.Settled = false
        p7.Painted = nil
        p7:Step(0)
        p7:SetActive(true)
    end,
    Init = function(p9) -- Init | line: 153
        p9.Controllers.Map:OnWorldReady(function(p10) -- line: 154
            -- upvalues: p9 (copy)
            p9:Attach(p10)
        end)
    end
}
