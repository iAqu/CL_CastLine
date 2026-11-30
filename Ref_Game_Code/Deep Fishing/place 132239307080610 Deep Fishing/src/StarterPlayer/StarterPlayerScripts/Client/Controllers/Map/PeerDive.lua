-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local t1 = {}

t1.Seen = setmetatable({}, {
    __mode = "k"
})
t1.Dives = setmetatable({}, {
    __mode = "k"
})
t1.Warned = false

local function easeInOut(p1) -- line: 20
    return (1 - math.cos(3.141592653589793 * p1)) / 2
end

local function landedAt(p2) -- line: 25
    local ThrownAt = p2.ThrownAt
    local v2, _ipairs, v3, v4

    if type(ThrownAt) == "number" then
        if type(p2.ArcDuration) == "number" then
            v2 = p2.ThrownAt + p2.ArcDuration
            _ipairs = ipairs
            v3 = p2.Bounces or {}
            v4 = false
        else
            v4 = true
        end
    else
        v4 = true
    end

    if v4 then
        return nil
    end

    for _, v5 in _ipairs(v3) do
        v2 += tonumber(v5.Duration) or 0
    end

    return v2
end

function t1.Dive(p3, p4, p5) -- line: 36
    -- upvalues: RunService (copy)
    local W15 = p3.Config.PolishConfig.W15
    local BossEvent = rawget(p3.Controllers.Map, "BossEvent")
    local v6 = BossEvent and BossEvent.Views[p4]
    local v7, v8, t6, v9

    if not v6 or v6.State ~= "Idle" or v6.Cast or v6.Swim then
        v9 = true
    elseif not v6.Model.Parent or p3.Dives[v6] then
        v9 = true
    else
        local Rig = v6.Rig

        v7 = v6.Travel or Vector3.new(0, 0, 0)
        v8 = Vector3.new(p5.X - Rig.Center.X, 0, p5.Z - Rig.Center.Z)
        t6 = {}
        t6[1] = v8

        if v8.Magnitude > W15.Reach then
            v8 = v8.Unit * W15.Reach
            t6[1] = v8
        end

        v9 = false
    end

    if v9 then
        return false
    end

    local t7 = {
        Connection = nil,
        View = v6,
        From = v7,
        To = v8,
        Started = os.clock()
    }

    p3.Dives[v6] = t7
    BossEvent:PlayFarRoar(v6, W15.RoarSpeed, W15.RoarGain)
    t7.Connection = RunService.Heartbeat:Connect(((function(p6)
        return function() -- line: 52
            -- upvalues: p6 (copy), p3 (copy), W15 (copy), BossEvent (copy), v6 (copy), v7 (ref), t7 (copy)
            if BossEvent.Views[v6.Name] == v6 and v6.State == "Idle" and not v6.Cast and not v6.Swim then
                local v13 = math.min((os.clock() - t7.Started) / W15.SwimTime, 1)
                local v14 = p6[1]
                local v15 = 3.141592653589793 * v13

                v6.Travel = v7:Lerp(v14, (1 - math.cos(v15)) / 2)

                if v13 >= 1 then
                    t7.Connection:Disconnect()
                    p3.Dives[v6] = nil
                    BossEvent:Sink(v6)
                end

                return
            end

            t7.Connection:Disconnect()
            p3.Dives[v6] = nil
        end
    end)(t6)))

    return true
end

function t1.Check(p7) -- line: 70
    -- upvalues: Exact (copy), Players (copy), landedAt (copy)
    local W15 = p7.Config.PolishConfig.W15
    local Baits = rawget(p7.Controllers.Fishing, "Baits")
    local v16 = Baits and rawget(Baits, "Active")

    if W15.Enabled and v16 then
        local v17 = Exact()

        for v18, v19 in pairs(v16) do
            local Data = v18.Data

            if not p7.Seen[v18] and type(Data.Boss) == "string" and typeof(Data.Landing) == "Vector3" then
                local v20 = landedAt(Data)

                if v20 and not (v17 < v20 + W15.Delay) then
                    p7.Seen[v18] = true

                    if not (v20 + W15.Delay + W15.Slack < v17) then
                        local v21 = v19.Owner or Players:GetPlayerByUserId(Data.Owner)

                        if v21 and v21 ~= Players.LocalPlayer and p7.Controllers.Islands:SharesWorld(v21) then
                            p7.Last = {
                                Boss = Data.Boss,
                                Owner = v21.Name,
                                Dived = p7:Dive(Data.Boss, Data.Landing),
                                At = os.clock()
                            }
                        end
                    end
                end
            end
        end
    end
end

function t1.Init(p8) -- line: 99
    task.spawn(function() -- line: 100
        -- upvalues: p8 (copy)
        while true do
            task.wait(p8.Config.PolishConfig.W15.CheckEvery)

            local Check = p8.Check
            local ok, result = pcall(Check, p8)

            if not ok and not p8.Warned then
                p8.Warned = true
                warn(string.format("[PeerDive] %s", (tostring(result))))
            end
        end
    end)
end

return t1
