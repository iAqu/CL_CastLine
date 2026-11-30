-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local t1 = {
    ColorCorrection = {
        Offset = true,
        Saturation = -0.04,
        Brightness = -0.05,
        Contrast = 0.04,
        TintColor = Color3.fromRGB(255, 232, 226)
    },
    Lighting = {
        Ambient = Color3.fromRGB(215, 158, 160)
    }
}
local t2 = {
    Pivots = {},
    Lighting = t1,
    Atmosphere = {
        Density = 0.28,
        Offset = 0.12,
        Glare = 0.25,
        Haze = 1.8,
        Color = Color3.fromRGB(205, 80, 90),
        Decay = Color3.fromRGB(95, 20, 35)
    },
    NightClock = 17
}

local function log(_, ...) -- line: 57
end

function t2.TweenModel(p2, p3, p4, p5, p6, p7) -- line: 63
    -- upvalues: TweenService (copy)
    local CFrameValue = Instance.new("CFrameValue")

    CFrameValue.Value = p3:GetPivot()
    CFrameValue.Parent = p3
    p2:AddInstance(CFrameValue)
    p2:Connect(CFrameValue.Changed, function(p8) -- line: 70
        -- upvalues: p3 (copy)
        if p3 and p3.Parent then
            p3:PivotTo(p8)
        end
    end)
    TweenService:Create(CFrameValue, TweenInfo.new(p5, p6, p7), {
        Value = p4
    }):Play()
end

function t2.SetNight(p9, p10, p11) -- line: 88
    local DayNight = p9.DayNight

    if DayNight and DayNight.SetForcedNight then
        DayNight:SetForcedNight(p10 and p9:IsPrimary("Bloodmoon"), p11, "Bloodmoon", 17)
    end
end

function t2.SetParticles(p12, p13) -- line: 99
    -- upvalues: log (copy)
    local BloodmoonModel_Client = workspace:FindFirstChild("BloodmoonModel_Client")

    if BloodmoonModel_Client then
        p12:SetModelParticles(BloodmoonModel_Client, p13)
    end

    log("SetParticles → enabled=%s", (tostring(p13)))
end

function t2.End(p14) -- line: 108
    -- upvalues: log (copy)
    log("End() called")
    p14:FinishStage("Bloodmoon")
    p14:SetParticles(false)

    local BloodmoonModel_Client = workspace:FindFirstChild("BloodmoonModel_Client")

    p14:Task(task.delay(3, function() -- line: 117
        -- upvalues: p14 (copy), log (copy)
        log("Handing lighting back")
        p14.Sky = nil
        p14:RefreshSky()
        p14:RefreshLighting(3)
        p14:SetNight(false)
    end))

    if BloodmoonModel_Client then
        p14:Task(task.delay(4, function() -- line: 133
            -- upvalues: p14 (copy), BloodmoonModel_Client (copy), log (copy)
            if BloodmoonModel_Client and BloodmoonModel_Client.Parent then
                log("Starting model despawn tween")
                p14:TweenModel(BloodmoonModel_Client, p14.Pivots.Despawn, 1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            end
        end))
        p14:Task(task.delay(5.5, function() -- line: 140
            -- upvalues: BloodmoonModel_Client (copy), log (copy)
            if BloodmoonModel_Client and BloodmoonModel_Client.Parent then
                log("Destroying model")
                BloodmoonModel_Client:Destroy()
            end
        end))
    end

    p14:Task(task.delay(6, function() -- line: 148
        -- upvalues: p14 (copy), log (copy)
        log("Clean() called")
        p14:Clean()
    end))
end

function t2.Start(p15) -- line: 154
    -- upvalues: log (copy)
    log("Start() called")
    p15:Clean()
    p15.Sky = nil

    local Bloodmoon = p15.Modules.World.PrefabFolder.Get("MutationEvents"):FindFirstChild("Bloodmoon")

    if not Bloodmoon then
        warn("[Bloodmoon] Prefab not found")

        return
    end

    local clone = Bloodmoon:Clone()

    clone.Name = "BloodmoonModel_Client"

    local v1 = p15:TakeSky(clone)

    if v1 then
        p15.Sky = v1
        p15:AddInstance(v1)
    end

    p15:BeginStage("Bloodmoon", clone)

    local Pivot = clone:GetPivot()

    p15.Pivots = {
        End = Pivot,
        Initial = Pivot * CFrame.new(0, -30, 0),
        Despawn = Pivot * CFrame.new(0, -70, 0)
    }
    clone:PivotTo(p15.Pivots.Initial)
    clone.Parent = workspace
    p15:AddInstance(clone)
    p15:TweenModel(clone, p15.Pivots.End, 1.8, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
    p15:RefreshLighting(3)
    p15:RefreshSky()
    p15:SetParticles(true)
    p15:SetNight(true, true)
end

return t2
