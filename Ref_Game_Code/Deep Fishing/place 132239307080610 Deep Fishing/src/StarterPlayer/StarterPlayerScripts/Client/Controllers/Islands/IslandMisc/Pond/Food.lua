-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local Splash = require(script:FindFirstAncestor("Controllers").Pets.Fishing.Splash)
local Fish = require(script.Parent.Fish)
local t1 = {
    Container = false,
    Water = false,
    Flights = false,
    Shares = false,
    Active = false,
    Watching = false,
    Thread = false,
    Seeded = false
}

function t1.ThrowOrigin(_) -- line: 25
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    return if HumanoidRootPart then HumanoidRootPart.Position + Vector3.new(0, 2, 0) else nil
end

function t1.Throw(p2, p3) -- line: 34
    local v1 = p2:ThrowOrigin()

    if not v1 then
        return
    end

    local function v2() -- line: 39
        -- upvalues: p2 (copy), p3 (copy)
        return p2.Content.Item.Food:GetInstance(p3)
    end

    local ok, result = pcall(v2)

    if not ok or not result then
        return
    end

    local t2 = {}

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
            table.insert(t2, {
                Part = descendant,
                Base = descendant.Transparency
            })
        end
    end

    result:PivotTo(CFrame.new(v1))
    result.Parent = p2.Container
    table.insert(p2.Flights, {
        Model = result,
        Parts = t2,
        From = v1,
        To = p2.Water.Position,
        Start = os.clock(),
        Spin = math.random() * 3.141592653589793 * 2
    })
    p2.Modules.Sound.Play("Throw")
end

function t1.StepFlight(p4, p5, p6) -- line: 68
    local v4 = math.clamp(p6 / 0.8, 0, 1)
    local v6 = math.max(((p5.To - p5.From) * Vector3.new(1, 0, 1)).Magnitude * 0.28, 5)

    local function sample(p7) -- line: 72
        -- upvalues: p4 (copy), p5 (copy), v6 (copy)
        return p5.From:Lerp(p5.To, p7) + Vector3.new(0, p4.Modules.Fishing.Arc.Height(v6, p7), 0)
    end

    local v11 = p5.From:Lerp(p5.To, v4) + Vector3.new(0, p4.Modules.Fishing.Arc.Height(v6, v4), 0)
    local v12 = p5.Spin + p6 * 9

    if v4 < 1 then
        local v14 = math.min(v4 + 0.02, 1)
        local v17 = p5.From:Lerp(p5.To, v14) + Vector3.new(0, p4.Modules.Fishing.Arc.Height(v6, v14), 0)
        local v19 = math.max(v14 - 0.02, 0)
        local v22 = v17 - (p5.From:Lerp(p5.To, v19) + Vector3.new(0, p4.Modules.Fishing.Arc.Height(v6, v19), 0))

        if v22.Magnitude > 0.01 then
            p5.Model:PivotTo(CFrame.lookAt(v11, v11 + v22) * CFrame.Angles(0, 0, v12))
        else
            p5.Model:PivotTo(CFrame.new(v11) * CFrame.Angles(0, 0, v12))
        end
    else
        if not p5.Landed then
            p5.Landed = true
            p4:Land(p5.To)
        end

        local v24 = math.clamp((p6 - 0.8) / 0.6, 0, 1)

        p5.Model:PivotTo(CFrame.new(v11 - Vector3.new(0, v24 * 1.2, 0)) * CFrame.Angles(0, v12, 0))

        for _, v26 in ipairs(p5.Parts) do
            v26.Part.Transparency = v26.Base + (1 - v26.Base) * v24
        end
    end
end

function t1.Land(p8, p9) -- line: 100
    -- upvalues: Splash (copy), Fish (copy)
    local PE08 = p8.Config.PolishConfig.PE08
    local Water = p8.Water

    if PE08.Enabled and Water then
        local v28 = Vector3.new(p9.X, Water.Position.Y + Water.Size.X / 2, p9.Z)

        if Splash.Folder then
            Splash.Splash(v28, PE08.SplashSize, PE08.SplashStrength)
            Splash.Ripple(v28, PE08.RippleSize)
            Splash.Sound("Drop", v28, PE08.SoundVolume)
        end

        Fish:Frenzy(p9, PE08.FrenzyTime, PE08.FrenzyBoost)
    end
end

function t1.Step(p10) -- line: 115
    local Water = p10.Water

    if Water and Water.Parent then
        local elapsed = os.clock()

        for i = #p10.Flights, 1, -1 do
            local v29 = p10.Flights[i]
            local v30 = elapsed - v29.Start

            if not v29.Model.Parent or v30 >= 1.4 then
                v29.Model:Destroy()
                table.remove(p10.Flights, i)
            else
                p10:StepFlight(v29, v30)
            end
        end
    end
end

function t1.Detect(p11) -- line: 133
    local v31 = p11.PlayerData:Get()
    local v32 = v31 and v31.Pond
    local Fed = v32 and v32.Fed or {}
    local t5 = {}

    for v33, v34 in pairs(Fed) do
        if type(v34) == "number" then
            t5[v33] = v34
        end
    end

    if p11.Seeded then
        for v35, v36 in pairs(t5) do
            if (p11.Shares[v35] or 0) + 1E-04 < v36 then
                p11:Throw(v35)
            end
        end
    end

    p11.Shares = t5
    p11.Seeded = true
end

function t1.EnsureWatch(p12) -- line: 155
    if p12.Watching then
        return
    end

    p12.Watching = true
    p12.PlayerData:OnUpdate("Pond", function() -- line: 160
        -- upvalues: p12 (copy)
        if p12.Active then
            p12:Detect()
        end
    end)
end

function t1.Start(p13, p14) -- line: 167
    p13:Stop()

    local Interactable = p14:FindFirstChild("Interactable")
    local PondWater = Interactable and Interactable:FindFirstChild("PondWater")

    if not (PondWater and PondWater:IsA("BasePart")) then
        return
    end

    p13.Active = true
    p13.Water = PondWater
    p13.Flights = {}
    p13.Shares = {}
    p13.Seeded = false

    local Model = Instance.new("Model")

    Model.Name = "PondFood"
    Model.Parent = PondWater
    p13.Container = Model
    p13:EnsureWatch()
    p13:Detect()
    p13.Thread = task.spawn(function() -- line: 185
        -- upvalues: p13 (copy)
        while p13.Active do
            task.wait()
            p13:Step()
        end
    end)
end

function t1.Stop(p15) -- line: 193
    p15.Active = false

    if p15.Thread then
        local cancel = task.cancel
        local Thread = p15.Thread

        pcall(cancel, Thread)
        p15.Thread = false
    end

    if p15.Container then
        p15.Container:Destroy()
        p15.Container = false
    end

    p15.Flights = false
    p15.Shares = false
    p15.Seeded = false
    p15.Water = false
end

return t1
