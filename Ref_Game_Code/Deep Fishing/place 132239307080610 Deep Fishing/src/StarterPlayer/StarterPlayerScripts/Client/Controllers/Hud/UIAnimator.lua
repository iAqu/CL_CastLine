-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local WaitFor = require(game.ReplicatedStorage.Shared.Utils.Common.WaitFor)
local t1 = {}
local t2 = {
    {
        Child = "Sunburst",
        DegreesPerSecond = 15,
        Container = { "HUD", "Right", "StarterPack" }
    },
    {
        Child = "Sunburst1",
        DegreesPerSecond = 10,
        Container = { "Interfaces", "GroupReward", "Content", "Sunburst" }
    }
}
local t3 = {
    {
        Child = "Sunburst2",
        Amplitude = 10,
        Speed = 1,
        Pause = 0.5,
        Container = { "Interfaces", "GroupReward", "Content", "Sunburst" }
    }
}

local function spinStep(p1, p2) -- line: 33
    p1.Object.Rotation += p1.DegreesPerSecond * p2
end

local function wobbleStep(p3, p4) -- line: 40
    if p3.Waited < p3.Pause then
        p3.Waited += p4
    else
        p3.Progress += p3.Speed * p4

        if p3.Progress >= 1 then
            p3.Progress = 0

            local To, From = p3.To, p3.From

            p3.From = To
            p3.To = From
            p3.Waited = 0
        else
            p3.Object.Rotation = p3.From + (p3.To - p3.From) * p3.Progress
        end
    end
end

function t1.Collect(_, p6, p7) -- line: 56
    local t4 = {}

    for _, child in ipairs(p6:GetChildren()) do
        if child.Name == p7 and child:IsA("GuiObject") then
            table.insert(t4, child)
        end
    end

    if #t4 == 0 then
        warn(string.format("[UIAnimator] %s has no GuiObject named %q", p6:GetFullName(), p7))
    end

    return t4
end

function t1.Gates(p8, p9) -- line: 71
    local t5 = {}
    local v1 = p9

    while v1 and v1 ~= p8.PlayerGui do
        if v1:IsA("ScreenGui") then
            table.insert(t5, {
                Property = "Enabled",
                Instance = v1
            })
        elseif v1:IsA("GuiObject") then
            table.insert(t5, {
                Property = "Visible",
                Instance = v1
            })
        end

        v1 = v1.Parent
    end

    return t5
end

function t1.Refresh(p10, p11) -- line: 85
    local v2 = true

    for _, v3 in ipairs(p11.Gates) do
        if not v3.Instance[v3.Property] then
            v2 = false
            break
        end
    end

    if v2 == p11.Shown then
        return
    end

    p11.Shown = v2
    p10.ShownCount += v2 and 1 or -1
    p10:Sync()
end

function t1.Sync(p12) -- line: 103
    -- upvalues: RunService (copy)
    if not (p12.ShownCount > 0) or p12.Connection then
        if p12.ShownCount <= 0 and p12.Connection then
            p12.Connection:Disconnect()
            p12.Connection = nil
        end
    else
        p12.Connection = RunService.RenderStepped:Connect(function(p13) -- line: 105
            -- upvalues: p12 (copy)
            for _, v4 in ipairs(p12.Entries) do
                if v4.Shown and v4.Object.Parent then
                    v4.Step(v4, p13)
                end
            end
        end)
    end
end

function t1.Add(p14, p15) -- line: 118
    p15.Gates = p14:Gates(p15.Object)
    p15.Shown = false
    table.insert(p14.Entries, p15)

    for _, v5 in ipairs(p15.Gates) do
        v5.Instance:GetPropertyChangedSignal(v5.Property):Connect(function() -- line: 124
            -- upvalues: p14 (copy), p15 (copy)
            p14:Refresh(p15)
        end)
    end

    p14:Refresh(p15)
end

function t1.Init(p16) -- line: 131
    -- upvalues: Players (copy), WaitFor (copy), t2 (copy), t3 (copy), spinStep (copy), wobbleStep (copy)
    p16.Entries = {}
    p16.ShownCount = 0
    p16.Connection = nil

    local PlayerGui = WaitFor.Child(Players.LocalPlayer, "PlayerGui")

    if not PlayerGui then
        return
    end

    p16.PlayerGui = PlayerGui

    for _, v6 in ipairs(t2) do
        local v7 = WaitFor.Path(PlayerGui, v6.Container)

        if v7 then
            for _, v8 in ipairs(p16:Collect(v7, v6.Child)) do
                p16:Add({
                    Object = v8,
                    Step = spinStep,
                    DegreesPerSecond = v6.DegreesPerSecond
                })
            end
        end
    end

    for _, v9 in ipairs(t3) do
        local v10 = WaitFor.Path(PlayerGui, v9.Container)

        if v10 then
            for _, v11 in ipairs(p16:Collect(v10, v9.Child)) do
                p16:Add({
                    Progress = 0,
                    Waited = 0,
                    Object = v11,
                    Step = wobbleStep,
                    Speed = v9.Speed,
                    Pause = v9.Pause,
                    From = -v9.Amplitude,
                    To = v9.Amplitude
                })
            end
        end
    end
end

return t1
