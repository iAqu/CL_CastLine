-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local Dialog = require(ReplicatedStorage.Shared.Modules.Interaction.Dialog)
local FramesController = require(ReplicatedStorage.Shared.UI.Modules.Controller.FramesController)
local MomentsState = require(ReplicatedStorage.Shared.Modules.UI.MomentsState)
local Tutorial = require(ReplicatedStorage.Shared.Events.Tutorial)
local t1 = {
    Blocking = nil,
    Guide = nil,
    GuideAt = 0,
    LastBlockingClosed = (-1e999),
    IdleSince = nil,
    TutorialDoneAt = nil,
    SawTutorial = false,
    PlayedBase = 0,
    LastError = nil,
    StartedAt = os.clock(),
    Waiting = {},
    PlayedAt = os.clock()
}

return {
    Knobs = function(p1) -- Knobs | line: 31
        return p1.Config.MomentsConfig
    end,
    IsCalm = function(p2) -- IsCalm | line: 35
        return p2:Knobs().IsCalm(p2.PlayerData:Get())
    end,
    AnyPanelOpen = function(_) -- AnyPanelOpen | line: 39
        -- upvalues: FramesController (copy)
        return FramesController:IsOpened({
            IsAnyOpened = true
        })
    end,
    SessionTime = function(_) -- SessionTime | line: 43
        -- upvalues: t1 (copy)
        return os.clock() - t1.StartedAt
    end,
    TotalPlayed = function(p5) -- TotalPlayed | line: 47
        -- upvalues: t1 (copy)
        return (math.max(t1.PlayedBase + (os.clock() - t1.PlayedAt), p5:SessionTime()))
    end,
    IsBusy = function(p6) -- IsBusy | line: 51
        -- upvalues: GuiService (copy), Players (copy), HideAll (copy), Dialog (copy), Tutorial (copy)
        local Controllers = p6.Controllers
        local v2 = p6.PlayerData:Get()

        if not (v2 and Tutorial.IsDone(v2.Tutorial)) or Players.LocalPlayer:GetAttribute("IntroCameraDone") ~= true and p6:SessionTime() < p6:Knobs().INTRO_WAIT then
            return true
        end

        local ThrowCinematic = Controllers.ThrowCinematic

        if ThrowCinematic.Active == true or rawget(ThrowCinematic, "OutroToken") then
            return true
        end

        local Fishing = Controllers.Fishing

        if Fishing.Charging == true or Fishing.AutoFishing ~= nil and Fishing.AutoFishing.On == true then
            return true
        end

        local Cutscene = Controllers.Cutscene

        if rawget(Cutscene, "Sub") == nil or Cutscene:IsBusy() then
            return true
        end

        local TutorialGift = rawget(Controllers.Hud, "TutorialGift")

        if TutorialGift ~= nil and TutorialGift:HoldState() ~= nil then
            return true
        end

        return HideAll.IsPushed() or Dialog.AnyActive() or GuiService.MenuIsOpen or p6:AnyPanelOpen()
    end,
    Log = function(p7, p8, p9) -- Log | line: 79
        -- upvalues: RunService (copy)
        if RunService:IsStudio() then
            print(string.format("[Moments] %6.1fs %s %s", p7:SessionTime(), p8, p9))
        end
    end,
    StepOf = function(p10, p11) -- StepOf | line: 85
        local v3 = p10:Knobs().Moments[p11]

        if v3 then
            return v3.Step
        end

        return 1e999
    end,
    Request = function(p12, p13, p14) -- Request | line: 90
        -- upvalues: t1 (copy)
        if p12:IsCalm() then
            if not t1.Waiting[p13] then
                t1.Waiting[p13] = {
                    Open = p14,
                    Since = os.clock()
                }
                p12:Log(p13, "queued")
            end
        else
            p14()
        end
    end,
    BlockingOpen = function(p15) -- BlockingOpen | line: 102
        -- upvalues: t1 (copy)
        local Blocking = t1.Blocking

        if not Blocking then
            return false
        end

        local elapsed = os.clock()

        if Blocking.Native then
            return elapsed < Blocking.At + p15:Knobs().NATIVE_HOLD
        end

        if elapsed < Blocking.At + 1 then
            return true
        end

        return (p15:AnyPanelOpen())
    end,
    InQuietWindow = function(p16, p17) -- InQuietWindow | line: 114
        -- upvalues: t1 (copy)
        local elapsed = os.clock()

        if not (t1.TutorialDoneAt and elapsed - t1.TutorialDoneAt < p16:Knobs().AFTER_TUTORIAL) then
            return elapsed - t1.LastBlockingClosed < p17
        end

        return true
    end,
    Eligible = function(p18, p19) -- Eligible | line: 122
        -- upvalues: t1 (copy)
        local v4 = p18:Knobs().Moments[p19]

        if v4 then
            if v4.AfterPromise and p18:Knobs().PromiseQuiet(p18.PlayerData:Get(), p18:TotalPlayed()) then
                return false
            end

            v4 = v4.AfterTutorial
        end

        if not (v4 and t1.TutorialDoneAt) then
            return true
        end

        return v4 <= os.clock() - t1.TutorialDoneAt
    end,
    NextWaiting = function(p20) -- NextWaiting | line: 134
        -- upvalues: t1 (copy)
        local n1 = 1e999
        local n2 = 1e999
        local v5

        for v6, v7 in pairs(t1.Waiting) do
            if p20:Eligible(v6) then
                local v8 = p20:StepOf(v6)

                if v8 < n1 or v8 == n1 and v7.Since < n2 then
                    n1 = v8
                    n2 = v7.Since
                    v5 = v6
                end
            end
        end

        return v5
    end,
    CanGuide = function(p21, p22) -- CanGuide | line: 148
        -- upvalues: t1 (copy)
        if not p21:IsCalm() then
            return true
        end

        local v9 = p21:Knobs()

        if p21:BlockingOpen() or p21:InQuietWindow(v9.GUIDE_GAP) then
            return false
        end

        local v10 = p21:NextWaiting()

        if v10 and p21:StepOf(v10) < p21:StepOf(p22) and not p21:InQuietWindow(v9.BLOCKING_GAP) then
            return false
        end

        if t1.Guide ~= nil and t1.Guide ~= p22 then
            return os.clock() - t1.GuideAt >= v9.GUIDE_MAX
        end

        return true
    end,
    GuideStarted = function(p23, p24) -- GuideStarted | line: 166
        -- upvalues: t1 (copy)
        if t1.Guide == p24 then
            return
        end

        t1.Guide = p24
        t1.GuideAt = os.clock()
        p23:Log(p24, "guide started")
    end,
    GuideEnded = function(p25, p26) -- GuideEnded | line: 175
        -- upvalues: t1 (copy)
        if t1.Guide == p26 then
            t1.Guide = nil
            p25:Log(p26, "guide ended")
        end
    end,
    Grant = function(p27, p28, p29) -- Grant | line: 183
        -- upvalues: MomentsState (copy), t1 (copy)
        local elapsed = os.clock()

        MomentsState.LaneHoldUntil = elapsed + 1

        local Open = p29.Open
        local ok, result = pcall(Open)

        if not ok then
            warn(string.format("moments_open_failed %s: %s", p28, (tostring(result))))

            return
        end

        if result == false then
            p27:Log(p28, "skipped")
        else
            local v11 = p27:Knobs().Moments[p28]

            t1.Blocking = {
                Id = p28,
                At = elapsed,
                Native = v11 ~= nil and v11.Native == true
            }
            p27:Log(p28, "opened")
        end
    end,
    Sync = function(p30) -- Sync | line: 200
        -- upvalues: MomentsState (copy), Tutorial (copy), t1 (copy)
        local v12 = p30.PlayerData:Get()

        MomentsState.Calm = p30:Knobs().IsCalm(v12)

        if not v12 then
            return
        end

        local v14 = tonumber(v12.Stats and v12.Stats.SecondsPlayed)

        if v14 and v14 ~= t1.PlayedBase then
            t1.PlayedBase = v14
            t1.PlayedAt = os.clock()
        end

        if Tutorial.IsDone(v12.Tutorial) then
            if t1.TutorialDoneAt == nil then
                t1.TutorialDoneAt = if t1.SawTutorial then os.clock() else (-1e999)
            end
        else
            t1.SawTutorial = true
        end
    end,
    Pump = function(p31) -- Pump | line: 218
        -- upvalues: t1 (copy)
        p31:Sync()

        if p31:IsCalm() then
            local elapsed = os.clock()

            if p31:BlockingOpen() then
                t1.IdleSince = nil
            else
                if t1.Blocking then
                    p31:Log(t1.Blocking.Id, "closed")
                    t1.Blocking = nil
                    t1.LastBlockingClosed = elapsed
                    t1.IdleSince = nil
                end

                local v16 = p31:NextWaiting()

                if v16 then
                    local v17 = p31:Knobs()

                    if not p31:InQuietWindow(v17.BLOCKING_GAP) then
                        local v18 = t1.Waiting[v16]
                        local v19 = elapsed - v18.Since >= v17.MAX_HOLD

                        if p31:IsBusy() and (not v19 or p31:AnyPanelOpen()) then
                            t1.IdleSince = nil
                        else
                            t1.IdleSince = t1.IdleSince or elapsed

                            if not (elapsed - t1.IdleSince < v17.IDLE) or v19 then
                                t1.Waiting[v16] = nil
                                t1.IdleSince = nil
                                p31:Grant(v16, v18)
                            end
                        end
                    end
                end
            end
        else
            for v20, v21 in pairs(t1.Waiting) do
                t1.Waiting[v20] = nil
                task.spawn(v21.Open)
            end
        end
    end,
    Init = function(p32) -- Init | line: 263
        -- upvalues: t1 (copy)
        p32:Sync()
        task.spawn(function() -- line: 265
            -- upvalues: p32 (copy), t1 (copy)
            while true do
                task.wait(0.25)

                local Pump = p32.Pump
                local ok, result = pcall(Pump, p32)

                if not ok and result ~= t1.LastError then
                    t1.LastError = result
                    warn(string.format("moments_pump_failed: %s", (tostring(result))))
                end
            end
        end)
    end
}
