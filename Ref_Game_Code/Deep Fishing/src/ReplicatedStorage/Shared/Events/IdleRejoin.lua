-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local t1 = {
    LastInput = os.clock()
}
local t2 = {
    [Enum.TeleportResult.Failure] = true,
    [Enum.TeleportResult.Flooded] = true
}
local t3 = {
    [Enum.UserInputType.MouseMovement] = true,
    [Enum.UserInputType.MouseWheel] = true,
    [Enum.UserInputType.Touch] = true
}
local t4 = {
    [Enum.KeyCode.Thumbstick1] = true,
    [Enum.KeyCode.Thumbstick2] = true
}

function t1.Server(p1) -- line: 40
    -- upvalues: Time (copy), Players (copy), RunService (copy), ServerScriptService (copy), TeleportService (copy), t2 (copy)
    local ProfileStore = require(ServerScriptService.Modules.ProfileStore)
    local IdleRejoin = p1.Events.Server("IdleRejoin")
    local t5 = {}
    local t6 = {}
    local t7 = {}
    local v1 = false

    local function kick(p2) -- line: 48
        p2:Kick(string.format("You were idle for %d minutes. Your progress is saved -- rejoin to keep playing!", 15))
    end

    local function teleport(p3, p4) -- line: 52
        -- upvalues: t6 (copy), Players (copy), TeleportService (copy)
        local v2 = t6[p3]

        if not v2 then
            return false
        end

        v2.SameServer = p4

        local TeleportOptions = Instance.new("TeleportOptions")

        if p4 then
            TeleportOptions.ServerInstanceId = game.JobId
        end

        local function send() -- line: 62
            -- upvalues: p3 (copy), TeleportOptions (copy), TeleportService (copy)
            local function v3() -- line: 63
                -- upvalues: p3 (copy), TeleportOptions (copy), TeleportService (copy)
                TeleportService:TeleportAsync(game.PlaceId, {
                    p3
                }, TeleportOptions)
            end

            return pcall(v3)
        end

        local function v4() -- line: 63
            -- upvalues: p3 (copy), TeleportOptions (copy), TeleportService (copy)
            TeleportService:TeleportAsync(game.PlaceId, {
                p3
            }, TeleportOptions)
        end

        local ok, result = pcall(v4)

        if not ok then
            task.wait(3)

            if p3.Parent ~= Players then
                return false
            end

            local function v5() -- line: 63
                -- upvalues: p3 (copy), TeleportOptions (copy), TeleportService (copy)
                TeleportService:TeleportAsync(game.PlaceId, {
                    p3
                }, TeleportOptions)
            end

            ok, result = pcall(v5)
        end

        if not ok then
            warn(string.format("IdleRejoin: teleport failed for %s: %s", p3.Name, (tostring(result))))
        end

        return ok
    end

    local function teleportNewServerOrKick(p5) -- line: 81
        -- upvalues: teleport (copy)
        if not teleport(p5, false) then
            p5:Kick(string.format("You were idle for %d minutes. Your progress is saved -- rejoin to keep playing!", 15))
        end
    end

    TeleportService.TeleportInitFailed:Connect(function(p6, p7, p8) -- line: 87
        -- upvalues: t6 (copy), teleport (copy), Players (copy), t2 (copy)
        local v6 = t6[p6]

        if v6 then
            if not t2[p7] or v6.Retried then
                if not v6.SameServer then
                    warn(string.format("IdleRejoin: teleport init failed for %s (%s): %s", p6.Name, tostring(p7), (tostring(p8))))
                end

                if not v6.SameServer or not teleport(p6, false) then
                    p6:Kick(string.format("You were idle for %d minutes. Your progress is saved -- rejoin to keep playing!", 15))
                end
            else
                v6.Retried = true

                local SameServer = v6.SameServer

                task.delay(3, function() -- line: 95
                    -- upvalues: p6 (copy), v6 (copy), SameServer (copy), t6 (copy), teleport (copy), Players (copy)
                    if t6[p6] ~= v6 or p6.Parent ~= Players or teleport(p6, SameServer) then
                        return
                    end

                    local v7, v8

                    if SameServer then
                        v7 = p6
                        v8 = teleport(p6, false)
                    else
                        p6:Kick(string.format("You were idle for %d minutes. Your progress is saved -- rejoin to keep playing!", 15))
                    end

                    if not (SameServer and v8 or not SameServer) then
                        v7:Kick(string.format("You were idle for %d minutes. Your progress is saved -- rejoin to keep playing!", 15))
                    end
                end)
            end
        end
    end)
    Players.PlayerRemoving:Connect(function(p9) -- line: 120
        -- upvalues: t5 (copy), t6 (copy), t7 (copy)
        t5[p9] = nil
        t6[p9] = nil
        task.delay(5, function() -- line: 123
            -- upvalues: p9 (copy), t7 (copy)
            t7[p9] = nil
        end)
    end)

    local function writeTeleportData(p10, p11, p12) -- line: 128
        -- upvalues: p1 (copy), t7 (copy), Time (copy)
        local v9 = p10.Character and p10.Character:FindFirstChild("HumanoidRootPart")
        local v10 = v9 and v9.Position
        local v11 = t7[p10]
        local v12 = Time.Now()

        p11.Data.LastLeave = v12
        p11.Data.BoatResume = p1.Server.Controllers.Boat:Snapshot(p10)
        p11.Data.TeleportData = {
            Reason = p12,
            At = v12,
            Position = if v10 then {
                v10.X,
                v10.Y,
                v10.Z
            } else nil,
            Boat = p11.Data.BoatResume ~= nil,
            AutoFishing = v11 ~= nil and v11.AutoFishing,
            DoubleSpeed = v11 ~= nil and v11.DoubleSpeed,
            IceAuto = v11 ~= nil and v11.IceAuto
        }
    end

    ProfileStore:OnPlayerLoaded(function(p13, p14) -- line: 146
        -- upvalues: v1 (ref), writeTeleportData (copy)
        if p14 then
            p14.OnLastSave:Connect(function(p15) -- line: 150
                -- upvalues: p13 (copy), p14 (copy), v1 (ref), writeTeleportData (copy)
                if p15 == "Shutdown" or v1 then
                    writeTeleportData(p13, p14, "Restart")
                end
            end)
        end
    end)
    game.ServerRestartScheduled:Connect(function() -- line: 158
        -- upvalues: v1 (ref)
        v1 = true
    end)

    local function rejoin(p16) -- line: 162
        -- upvalues: p1 (copy), t5 (copy), t6 (copy), teleport (copy), writeTeleportData (copy), Players (copy), RunService (copy)
        if t5[p16] then
            return
        end

        t5[p16] = true

        local Profile = p1.Server.ProfileStore:GetProfile(p16)

        if not Profile then
            return
        end

        writeTeleportData(p16, Profile, "IdleRejoin")
        Profile:Save()

        if RunService:IsStudio() then
            warn(string.format("IdleRejoin: %s hit the idle limit; teleports don't run in Studio", p16.Name))
        else
            t6[p16] = {
                SameServer = false
            }

            if game.PrivateServerId == "" and #Players:GetPlayers() > 1 and teleport(p16, true) then
                return
            end

            if not teleport(p16, false) then
                p16:Kick(string.format("You were idle for %d minutes. Your progress is saved -- rejoin to keep playing!", 15))
            end
        end
    end

    IdleRejoin:Connect(function(p17, p18, p19) -- line: 188
        -- upvalues: p1 (copy), t7 (copy), rejoin (copy)
        if type(p19) == "table" then
            t7[p17] = {
                AutoFishing = p19.AutoFishing == true,
                DoubleSpeed = p19.DoubleSpeed == true,
                IceAuto = p19.IceAuto == true
            }
        end

        if p18 == "Rejoin" then
            rejoin(p17)
        elseif p18 == "Arrived" then
            local Profile = p1.Server.ProfileStore:GetProfile(p17, nil, true)

            if Profile then
                Profile.Data.TeleportData = nil
            end
        end
    end)
end

local function trackIdle(p20) -- line: 207
    -- upvalues: UserInputService (copy), t1 (copy), t3 (copy), t4 (copy)
    local v13 = false

    local function setIdle(p21) -- line: 210
        -- upvalues: p20 (copy), v13 (ref)
        if v13 ~= p21 then
            local v14 = p20.UI.Manager and p20.UI:Get("Footer")

            if v14 and v14.SetIdle then
                v13 = p21
                v14:SetIdle(p21)
            end
        end
    end

    local function onInput() -- line: 222
        -- upvalues: p20 (copy), v13 (ref), t1 (copy)
        t1.LastInput = os.clock()

        if v13 ~= false then
            local v15 = p20.UI.Manager and p20.UI:Get("Footer")

            if v15 then
                if not v15.SetIdle then
                    return
                end

                v13 = false
                v15:SetIdle(false)
            end
        end
    end

    UserInputService.InputBegan:Connect(onInput)
    UserInputService.InputChanged:Connect(function(p22) -- line: 228
        -- upvalues: p20 (copy), v13 (ref), t1 (copy), t3 (copy), t4 (copy)
        if t3[p22.UserInputType] then
            t1.LastInput = os.clock()

            if v13 == false then
                return
            end

            local v16 = p20.UI.Manager and p20.UI:Get("Footer")

            if v16 and v16.SetIdle then
                v13 = false
                v16:SetIdle(false)
            end
        elseif t4[p22.KeyCode] and p22.Position.Magnitude > 0.2 then
            t1.LastInput = os.clock()

            if v13 == false then
                return
            end

            local v17 = p20.UI.Manager and p20.UI:Get("Footer")

            if v17 then
                if not v17.SetIdle then
                    return
                end

                v13 = false
                v17:SetIdle(false)
            end
        end
    end)
    task.spawn(function() -- line: 236
        -- upvalues: p20 (copy), v13 (ref), t1 (copy)
        while true do
            task.wait(1)

            if os.clock() - t1.LastInput >= 120 and v13 ~= true then
                local v18 = p20.UI.Manager and p20.UI:Get("Footer")

                if v18 and v18.SetIdle then
                    v13 = true
                    v18:SetIdle(true)
                end
            end
        end
    end)
end

function t1.Client(p23) -- line: 246
    -- upvalues: Players (copy), RunService (copy), trackIdle (copy)
    trackIdle(p23)

    local IdleRejoin = p23.Events.Client("IdleRejoin")
    local v19 = false

    local function iceAutoOn() -- line: 252
        -- upvalues: p23 (copy)
        local v20 = p23.Controllers and p23.Controllers.Islands
        local v21 = v20 and rawget(v20, "IslandMisc")

        if not v21 or v21.ActiveName ~= "IceFishing" then
            return false
        end

        local IceFishing = v21:ModuleFor("IceFishing")

        return IceFishing ~= nil and IceFishing.AutoOn == true
    end

    local function currentState() -- line: 262
        -- upvalues: p23 (copy)
        local v22 = p23.Controllers and p23.Controllers.Fishing.AutoFishing
        local v23 = p23.Controllers and p23.Controllers.ThrowCinematic
        local t13 = {}

        t13.AutoFishing = v22 ~= nil and v22.On == true
        t13.DoubleSpeed = v23 ~= nil and v23:DoubleSpeedEnabled()

        local v24 = p23.Controllers and p23.Controllers.Islands
        local v25 = v24 and rawget(v24, "IslandMisc")

        if not v25 or v25.ActiveName ~= "IceFishing" then
            t13.IceAuto = false
        else
            local IceFishing = v25:ModuleFor("IceFishing")

            t13.IceAuto = IceFishing ~= nil and IceFishing.AutoOn == true
        end

        return t13
    end

    task.delay(10, function() -- line: 272
        -- upvalues: p23 (copy), IdleRejoin (copy), currentState (copy)
        local v26 = p23.PlayerData:Get()

        if v26 and v26.TeleportData ~= nil then
            IdleRejoin:Fire(true, "Arrived")
        end

        local v27 = p23.Utils.Common.Resume(v26)

        if not v27 or v27.Reason ~= "Restart" then
            if v27 and v27.Reason == "IdleRejoin" then
                p23.Utils.Messaging.Notification({
                    Text = "Welcome back! <font color=\"#FFC800\">Reconnected</font> to keep your progress safe",
                    Style = "Info",
                    Duration = 5
                })
            end
        else
            p23.Utils.Messaging.Notification({
                Text = "Server updated, <font color=\"#FFC800\">you're back where you left off</font>",
                Style = "Info",
                Duration = 5
            })
        end

        local v28

        while true do
            local v29 = currentState()

            if v28 and v29.AutoFishing == v28.AutoFishing and v29.DoubleSpeed == v28.DoubleSpeed and v29.IceAuto == v28.IceAuto then
                task.wait(1)
                continue
            end

            IdleRejoin:Fire(true, "State", v29)
            v28 = v29
            task.wait(1)
        end
    end)

    if RunService:IsStudio() then
        return
    end

    local v30 = false

    Players.LocalPlayer.Idled:Connect(function(p24) -- line: 309
        -- upvalues: p23 (copy), IdleRejoin (copy), v19 (ref), currentState (copy), v30 (ref)
        if v19 then
            return
        end

        if p24 >= 900 then
            v19 = true
            IdleRejoin:Fire(true, "Rejoin", (currentState()))
        else
            local v31 = p24 >= 840
            local v32

            if v31 then
                v32 = v30
            else
                v30 = false
            end

            if not (v31 and v32 or not v31) then
                v30 = true
                p23.Utils.Messaging.Notification({
                    Text = "Away? <font color=\"#FFC800\">Reconnecting you soon</font> to keep your progress safe",
                    Style = "Warning",
                    Duration = 6
                })
            end
        end
    end)
end

return t1
