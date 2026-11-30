-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local t1 = {
    Net = false,
    Token = false
}
local t2 = {
    {
        Name = "Fish",
        Period = 2.3,
        Phase = 0
    },
    {
        Name = "Fish2",
        Period = 2.9,
        Phase = 1.9
    },
    {
        Name = "Fish3",
        Period = 2.6,
        Phase = 3.7
    }
}

function t1.Resolve(p1) -- line: 66
    -- upvalues: t2 (copy)
    local v1 = p1.Modules.World.WorldFolder.Reference("NPC_Offline", 30)
    local v2 = v1 and v1:FindFirstChild("Fishing Net")

    if not v2 then
        return false
    end

    local Pivot = v2:GetPivot()
    local child

    for _, child2 in ipairs(v2:GetChildren()) do
        if child2:IsA("Model") and string.match(child2.Name, "^ModelLevel%d+$") then
            child = child2
            break
        end
    end

    local t3 = {}

    for _, v3 in ipairs(t2) do
        local v4 = child and child:FindFirstChild(v3.Name)

        if v4 and v4:IsA("Model") then
            table.insert(t3, {
                Model = v4,
                Local = Pivot:ToObjectSpace(v4:GetPivot()),
                Period = v3.Period,
                Phase = v3.Phase
            })
        end
    end

    p1.Net = v2
    p1.Base = Pivot
    p1.Fish = t3

    return true
end

function t1.InView(p2) -- line: 105
    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return false
    end

    local v5, v6 = CurrentCamera:WorldToViewportPoint(p2.Base.Position)

    if v6 then
        return true
    end

    if v5.Z <= 0 then
        return false
    end

    local ViewportSize = CurrentCamera.ViewportSize
    local v7 = ViewportSize.X * 0.125
    local v8 = ViewportSize.Y * 0.125

    if v5.X > -v7 and v5.X < ViewportSize.X + v7 and v5.Y > -v8 then
        return v5.Y < ViewportSize.Y + v8
    end

    return false
end

function t1.Step(p3, p4) -- line: 125
    p3.Elapsed = p4

    local Net = p3.Net

    if not (Net and Net.Parent) then
        p3:SetActive(false)
    else
        local v10 = math.min(p4 / 0.6, 1)
        local v16 = CFrame.new(0, math.sin(p4 * 6.283185307179586 / 3.4) * 0.14 * v10, 0) * p3.Base * CFrame.Angles(math.sin(p4 * 6.283185307179586 / 5.1) * 0.015707963267948967 * v10, 0, math.sin(p4 * 6.283185307179586 / 4.3) * 0.015707963267948967 * v10)

        Net:PivotTo(v16)

        for _, v17 in ipairs(p3.Fish) do
            local Model = v17.Model

            if not Model.Parent then
                p3:Rebind()

                return
            end

            local v19 = math.sin(p4 * 6.283185307179586 / v17.Period + v17.Phase) * v10

            Model:PivotTo(v16 * v17.Local * CFrame.new(v19 * 0.12, 0, 0) * CFrame.Angles(0, v19 * 0.027925268031909273, 0))
        end
    end
end

function t1.Rebind(p5) -- line: 165
    if not (p5.Net and p5.Net.Parent and p5.Base) then
        return
    end

    p5:SetActive(false)
    p5.Net:PivotTo(p5.Base)
    p5:Resolve()
end

function t1.SetActive(p6, p7) -- line: 174
    -- upvalues: RunService (copy)
    if p7 == (p6.Connection ~= nil) then
        return
    end

    if not p7 then
        p6.Connection:Disconnect()
        p6.Connection = nil

        return
    end

    local v20 = os.clock() - (p6.Elapsed or 0)
    local n1 = 0

    p6.Connection = RunService.Heartbeat:Connect(function(p8) -- line: 197
        -- upvalues: p6 (copy), v20 (copy), n1 (ref)
        n1 -= p8

        if not (n1 > 0) then
            n1 = 0.03333333333333333
            p6:Step(os.clock() - v20)
        end
    end)
end

function t1.Suspend(p9, p10) -- line: 213
    p9.SuspendUntil = os.clock() + p10
    p9:SetActive(false)

    if p9.Net and p9.Net.Parent and p9.Base then
        p9.Net:PivotTo(p9.Base)
    end
end

function t1.Init(p11) -- line: 221
    -- upvalues: Players (copy)
    p11.Controllers.Map:OnWorldReady(function() -- line: 222
        -- upvalues: p11 (copy), Players (copy)
        p11:SetActive(false)
        p11.Net = false

        if not p11:Resolve() then
            return
        end

        local t5 = {}

        p11.Token = t5
        task.spawn(function() -- line: 231
            -- upvalues: t5 (copy), p11 (copy), Players (copy)
            while p11.Token == t5 do
                local v21 = false
                local v22 = false
                local v23 = false
                local v24 = false
                local v25 = false
                local v26 = false

                if p11.Net then
                    v21 = true
                else
                    v26 = true
                end

                if v21 then
                    if p11.Net.Parent then
                        v22 = true
                    else
                        v26 = true
                    end
                end

                v21 = false

                if v22 then
                    if p11.SuspendUntil then
                        v21 = true
                    else
                        v23 = true
                    end
                end

                v22 = false

                if v21 then
                    if os.clock() < p11.SuspendUntil then
                        v24 = true
                    else
                        v22 = true
                    end
                end

                v21 = false

                if v22 then
                    p11.SuspendUntil = nil
                    v23 = true
                    p11:Rebind()
                end

                v22 = false

                local Character, v27

                if v23 then
                    Character = Players.LocalPlayer.Character

                    if Character then
                        v22 = true
                    else
                        v27 = Character
                        v21 = true
                    end
                end

                v23 = false

                if v22 then
                    v27 = Character:FindFirstChild("HumanoidRootPart")
                    v21 = true
                end

                v22 = false

                local v28

                if v21 then
                    if v27 ~= nil then
                        v22 = true
                    else
                        v28 = false
                        v23 = true
                    end
                end

                v21 = false

                if v22 then
                    if (v27.Position - p11.Base.Position).Magnitude <= 140 then
                        v25 = true
                    else
                        v21 = true
                    end
                end

                if v21 then
                    v28 = false
                    v23 = true
                end

                v21 = false

                if v25 then
                    v28 = true
                    v23 = true
                end

                v25 = false

                local v29, v30

                if v23 then
                    v29 = p11

                    if v28 then
                        v25 = true
                    else
                        v30 = v28
                        v21 = true
                    end
                end

                if v25 then
                    v30 = p11:InView()
                    v21 = true
                end

                if v21 then
                    v29:SetActive(v30)
                    v26 = false
                    task.wait(0.25)
                end

                if v24 then
                    p11:SetActive(false)
                    v26 = false
                    task.wait(0.25)
                end

                if v26 then
                    break
                end
            end

            if p11.Token == t5 then
                p11:SetActive(false)
            end
        end)
    end)
end

return t1
