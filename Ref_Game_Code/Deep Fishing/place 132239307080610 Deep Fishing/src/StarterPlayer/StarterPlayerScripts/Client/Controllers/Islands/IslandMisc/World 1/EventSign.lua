-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CandyConfig = require(ReplicatedStorage.Shared.Config.CandyConfig)
local WorldsConfig = require(ReplicatedStorage.Shared.Config.WorldsConfig)
local PolishConfig = require(ReplicatedStorage.Shared.Config.PolishConfig)
local UnixTimestamp = DateTime.fromUniversalTime(2026, 11, 29, 16, 0).UnixTimestamp
local t1 = {}

local function deadline() -- line: 26
    -- upvalues: CandyConfig (copy), WorldsConfig (copy), PolishConfig (copy), UnixTimestamp (copy)
    local W14 = PolishConfig.W14

    if not W14.Enabled then
        return UnixTimestamp, "Autumn ends in: ", "Autumn is over!"
    end

    local v1 = WorldsConfig.DisplayNameOf(W14.World) or W14.World

    return CandyConfig.EndsAt, string.format(W14.PrefixFormat, v1), string.format(W14.EndedFormat, v1)
end

local function format(p1) -- line: 36
    local v2 = p1 // 86400
    local v3 = p1 // 3600 % 24
    local v4 = p1 // 60 % 60
    local v5 = p1 % 60

    if v2 > 0 then
        return string.format("%dd %02dh", v2, v3)
    end

    if v3 > 0 then
        return string.format("%dh %02dm", v3, v4)
    end

    if v4 > 0 then
        return string.format("%dm %02ds", v4, v5)
    end

    return string.format("%ds", v5)
end

function t1.Refresh(p2) -- line: 51
    -- upvalues: Time (copy), CandyConfig (copy), WorldsConfig (copy), PolishConfig (copy), UnixTimestamp (copy), format (copy)
    local Label = p2.Label

    if not Label then
        return false
    end

    local W14 = PolishConfig.W14
    local v6, v7, v8

    if W14.Enabled then
        local v9 = WorldsConfig.DisplayNameOf(W14.World) or W14.World

        v6 = CandyConfig.EndsAt
        v8 = string.format(W14.PrefixFormat, v9)
        v7 = string.format(W14.EndedFormat, v9)
    else
        v6 = UnixTimestamp
        v8 = "Autumn ends in: "
        v7 = "Autumn is over!"
    end

    local v11 = math.floor(v6 - Time.Now())

    if v11 <= 0 then
        Label.Text = v7

        return false
    end

    Label.Text = v8 .. format(v11)

    return true
end

function t1.Start(p3, p4) -- line: 66
    p3:Stop()

    local Interactable = p4:FindFirstChild("Interactable")
    local MapEventSign = Interactable and Interactable:FindFirstChild("MapEventSign")
    local Sign = MapEventSign and MapEventSign:FindFirstChild("Sign")
    local SurfaceGui = Sign and Sign:FindFirstChild("SurfaceGui")
    local TextLabel = SurfaceGui and SurfaceGui:FindFirstChild("TextLabel")

    if TextLabel and TextLabel:IsA("TextLabel") then
        p3.Label = TextLabel

        if p3:Refresh() then
            p3.PollThread = task.spawn(function() -- line: 82
                -- upvalues: p3 (copy)
                repeat
                    task.wait(1)
                until not p3:Refresh()

                p3.PollThread = nil
            end)
        end
    end
end

function t1.Stop(p5) -- line: 93
    if p5.PollThread then
        task.cancel(p5.PollThread)
        p5.PollThread = nil
    end

    p5.Label = nil
end

return t1
