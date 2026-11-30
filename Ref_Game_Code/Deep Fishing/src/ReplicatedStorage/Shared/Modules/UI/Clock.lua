-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Elapsed = require(ReplicatedStorage.Shared.Utils.Common.Elapsed)

require(ReplicatedStorage.Shared.Modules.Time)

local v1 = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, true)
local v2 = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local t1 = {
    GetRotateNumber = function(p1) -- GetRotateNumber | line: 14
        return p1:GetAttribute("RotateNumber") or 0
    end
}

function t1.GetRotation(p2) -- line: 18
    -- upvalues: t1 (copy)
    return t1.GetRotateNumber(p2) * 90
end

function t1.NextStep(p3, p4) -- line: 22
    -- upvalues: TweenService (copy), Elapsed (copy), v1 (copy), v2 (copy), t1 (copy)
    local v3 = p4 and math.max(0, p4)
    local Rotator = p3:FindFirstChild("Rotator")

    if not Rotator then
        return
    end

    local Timer = p3:FindFirstChild("Timer")

    if Timer and v3 then
        Timer.Text = Elapsed(v3, "Digital")
    end

    if not p3:GetAttribute("LastTick") then
        p3:SetAttribute("LastTick", tick())
    end

    if tick() - p3:GetAttribute("LastTick") < 0.4 then
        return
    end

    p3:SetAttribute("RotateNumber", t1.GetRotateNumber(p3) + 1)
    p3:SetAttribute("LastTick", tick())

    if t1.GetRotateNumber(p3) == 5 then
        Rotator.Rotation = 0
        p3:SetAttribute("RotateNumber", 1)
    end

    local v4 = t1.GetRotation(p3)

    TweenService:Create(Rotator, v1, {
        Rotation = v4
    }):Play()
    task.wait(0.3)
    TweenService:Create(Rotator, v2, {
        Rotation = v4 - 30
    }):Play()
    task.wait(0.1)
    Rotator.Rotation = v4
end

return t1
