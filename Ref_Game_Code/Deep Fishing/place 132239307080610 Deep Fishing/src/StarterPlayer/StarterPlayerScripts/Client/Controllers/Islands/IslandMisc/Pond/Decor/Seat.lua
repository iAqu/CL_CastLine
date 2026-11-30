-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {
    Sitting = false,
    Benches = {}
}

function t1.Set(p1, p2) -- line: 11
    if p1.Benches[p2] then
        return
    end

    local t2 = {
        Seats = {},
        Connections = {},
        Ready = {}
    }

    for _, descendant in ipairs(p2:GetDescendants()) do
        if descendant:IsA("Seat") then
            descendant.CanTouch = true
            table.insert(t2.Seats, descendant)
            table.insert(t2.Connections, descendant.Touched:Connect(function(p3) -- line: 20
                -- upvalues: p1 (copy), t2 (copy), descendant (copy)
                p1:Touch(t2, descendant, p3)
            end))
        end
    end

    p1.Benches[p2] = t2
end

function t1.Touch(p4, p5, p6, p7) -- line: 28
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character and p7:IsDescendantOf(Character) then
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

        if Humanoid and HumanoidRootPart and not Humanoid.Sit and not (Humanoid.Health <= 0) and not (os.clock() < (p5.Ready[p6] or 0)) then
            local Weld = Instance.new("Weld")

            Weld.Name = "SeatWeld"
            Weld.Part0 = p6
            Weld.Part1 = HumanoidRootPart
            Weld.C0 = CFrame.new(0, p6.Size.Y / 2, 0)
            Weld.C1 = CFrame.new(0, -(HumanoidRootPart.Size.Y / 2 + 0.6), 0)
            Weld.Parent = p6
            Humanoid.Sit = true
            p4.Sitting = {
                Bench = p5,
                Seat = p6,
                Weld = Weld,
                Humanoid = Humanoid,
                Connection = Humanoid:GetPropertyChangedSignal("Sit"):Connect(function() -- line: 54
                    -- upvalues: p4 (copy), Humanoid (copy)
                    if not Humanoid.Sit then
                        p4:Stand()
                    end
                end),
                Died = Humanoid.Died:Once(function() -- line: 59
                    -- upvalues: p4 (copy)
                    p4:Stand()
                end)
            }
        end
    end
end

function t1.Stand(p8) -- line: 65
    local Sitting = p8.Sitting

    if not Sitting then
        return
    end

    p8.Sitting = false
    Sitting.Connection:Disconnect()
    Sitting.Died:Disconnect()
    Sitting.Weld:Destroy()
    Sitting.Bench.Ready[Sitting.Seat] = os.clock() + 1

    if Sitting.Humanoid.Parent and Sitting.Humanoid.Sit then
        Sitting.Humanoid.Sit = false
    end
end

function t1.Unset(p9, p10) -- line: 80
    local v2 = p9.Benches[p10]

    if not v2 then
        return
    end

    p9.Benches[p10] = nil

    if p9.Sitting and p9.Sitting.Bench == v2 then
        p9:Stand()
    end

    for _, v3 in ipairs(v2.Connections) do
        v3:Disconnect()
    end

    for _, v4 in ipairs(v2.Seats) do
        v4.CanTouch = false
    end
end

return t1
