-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ContextActionService = game:GetService("ContextActionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local UserInputService = game:GetService("UserInputService")
local CatchFight = require(ReplicatedStorage.Shared.Modules.Fishing.CatchFight)
local SFXFolder = require(ReplicatedStorage.Shared.Utils.Common.SFXFolder)
local t2 = {
    PC = "CLICK VERY FAST",
    Mobile = "TAP VERY FAST",
    Console = "PRESS A VERY FAST"
}

return {
    View = function(p1) -- View | line: 120
        return p1.UI:Get("Fishing")
    end,
    HoldFooter = function(p2, p3) -- HoldFooter | line: 128
        local v1 = p2.UI and p2.UI:Get("Footer")

        if v1 and v1.SetHold then
            v1:SetHold("CatchFight", p3)
        end
    end,
    HoldProds = function(p4, p5) -- HoldProds | line: 135
        local v2 = p4.UI and p4.UI:Get("Left")

        if v2 and v2.SetFishingProdsHold then
            v2:SetFishingProdsHold(p5)
        end
    end,
    AutoFishing = function(p6) -- AutoFishing | line: 142
        local Fishing = p6.Controllers.Fishing

        return Fishing and rawget(Fishing, "AutoFishing")
    end,
    FightAge = function(p7) -- FightAge | line: 152
        local Fight = p7.Fight

        if not Fight then
            return 0
        end

        return os.clock() - (Fight.armedAt or Fight.startedAt)
    end,
    IsActive = function(p8) -- IsActive | line: 163
        return p8.Fight ~= nil and p8:FightAge() < 55
    end,
    HoldRise = function(p9) -- HoldRise | line: 170
        local Fight = p9.Fight

        if Fight and Fight.holdY then
            local ActiveLanding, MaxDepth = p9.Cinematic.ActiveLanding, p9.Cinematic.MaxDepth

            return if ActiveLanding and MaxDepth and not (MaxDepth <= 0) then math.clamp((Fight.holdY - (ActiveLanding.Y - MaxDepth)) / MaxDepth, 0, 1) else nil
        end

        return nil
    end,
    Offer = function(p10, p11) -- Offer | line: 186
        -- upvalues: CatchFight (copy)
        local v4 = if p11.boss then CatchFight.Boss else p10.Content.Item.Fish:Get(p11.name, true)

        if not CatchFight.Required(v4) then
            return false
        end

        if not p10.Fight and p10.Sub.Effects.Submerged then
            p10:Begin(p11, v4)
        end

        return true
    end,
    Begin = function(p12, p13, p14) -- Begin | line: 204
        -- upvalues: SoundService (copy), CatchFight (copy), SFXFolder (copy)
        local v5 = CatchFight.Required(p14)

        if not v5 then
            return
        end

        local elapsed = os.clock()
        local v6 = p12:AutoFishing()
        local t3 = {
            made = 0,
            fillVel = 0,
            armedAt = nil,
            lastCredit = 0,
            fish = p13,
            index = p13.index,
            required = v5,
            decay = CatchFight.Decay(p14),
            gain = (1 - CatchFight.StartFill) / v5,
            progress = CatchFight.StartFill,
            peak = CatchFight.StartFill,
            shown = CatchFight.StartFill,
            startedAt = elapsed,
            lastClick = elapsed,
            auto = v6 ~= nil and v6.DrivingThrow == true,
            nextAuto = elapsed
        }

        p12.Fight = t3
        p12.Sub.FightFX:Wake()
        p12.HideToken = nil
        p13.fighting = true
        p13.fightAnchor = p13.model:GetPivot().Position
        p13.fightStart = nil

        local PrimaryPart = p13.model.PrimaryPart

        t3.holdY = PrimaryPart and PrimaryPart.Position.Y or nil
        p12.Sub.FishSchool:Attach(p13)
        t3.aimWasLocked = p12.Cinematic.AimLocked == true
        p12.Cinematic.AimLocked = true

        local v7 = SoundService:FindFirstChild("Tick", true)

        if v7 and v7:IsA("Sound") then
            local clone = v7:Clone()

            clone.Parent = SFXFolder()
            t3.tick = clone
        end

        p12.Events.Client("FishHooked"):Fire(true, p13.index, "fight", nil, t3.auto)

        local v8 = p12:View()

        if v8 then
            v8:ShowCatchFight(function() -- line: 264
                -- upvalues: p12 (copy)
                p12:Click()
            end)
            v8:SetCatchFightFill(t3.progress)

            local v9 = p12.Content.Item.Fish.Items[p13.name]

            v8:TitleCatchFight(v9 and v9.Rarity, v9 and v9.UIName or p13.name)
        end

        p12:HoldFooter(true)
        p12:HoldProds(true)
        p12:TeachFirstFight(t3)
        p12.Modules.Sound.Play("FishBite")

        local Haptics = rawget(p12.Controllers.Input, "Haptics")

        if Haptics and not t3.auto then
            Haptics:Pulse("Bite")
        end

        p12.Cinematic:BaitTug(Vector3.new(0, -24, 0) + p13.dir * 6)
        p12.Cinematic.BiteTwangAt = os.clock()
        p12.Sub.RodFlex:Nudge(1.6)
        p12:Bind()
    end,
    TeachFirstFight = function(p15, p16) -- TeachFirstFight | line: 290
        -- upvalues: t2 (copy)
        if p16.auto then
            return
        end

        local v10 = p15.PlayerData:Get()

        if v10 and not v10.FightSeen then
            local v11 = if p15.Config.PolishConfig.C02.Enabled then string.format("It's fighting! <font color=\"#FFC800\">%s</font> to land it", t2[p15.Modules.Interaction.Device:Get()] or "CLICK VERY FAST") else "It's fighting! <font color=\"#FFC800\">CLICK VERY FAST</font> to land it"

            p15.Utils.Messaging.Notification({
                Duration = 5,
                Text = v11
            })
        end
    end,
    Bind = function(p17) -- Bind | line: 311
        -- upvalues: ContextActionService (copy), RunService (copy), UserInputService (copy)
        if not p17.StepConn then
            p17.StepConn = RunService.Heartbeat:Connect(function(p18) -- line: 313
                -- upvalues: p17 (copy)
                p17:Step(p18)
            end)
        end

        if p17.InputConn then
            return
        end

        p17.InputConn = UserInputService.InputBegan:Connect(function(p19, p20) -- line: 326
            -- upvalues: p17 (copy)
            if not p20 and p17.Fight then
                local UserInputType = p19.UserInputType

                if UserInputType == Enum.UserInputType.MouseButton1 or UserInputType == Enum.UserInputType.Touch then
                    p17:Click()
                end
            end
        end)
        ContextActionService:BindActionAtPriority("CatchFightMash", function(_, p22) -- line: 337
            -- upvalues: p17 (copy)
            if p22 == Enum.UserInputState.Begin then
                p17:Click()
            end

            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.Space, Enum.KeyCode.ButtonA)
    end,
    Unbind = function(p23) -- Unbind | line: 351
        -- upvalues: ContextActionService (copy)
        if p23.StepConn then
            p23.StepConn:Disconnect()
            p23.StepConn = nil
        end

        if p23.InputConn then
            p23.InputConn:Disconnect()
            p23.InputConn = nil
            ContextActionService:UnbindAction("CatchFightMash")
        end
    end,
    Click = function(p24) -- Click | line: 363
        -- upvalues: CatchFight (copy)
        local Fight = p24.Fight

        if Fight then
            local elapsed = os.clock()

            if not (elapsed - Fight.lastCredit < 1 / CatchFight.MaxClickRate) then
                Fight.lastCredit = elapsed
                Fight.lastClick = elapsed
                Fight.armedAt = Fight.armedAt or elapsed
                Fight.made += 1
                Fight.progress = math.min(Fight.progress + Fight.gain, 1)
                Fight.peak = math.max(Fight.peak, Fight.progress)
                Fight.fillVel += 0.35
                p24.Cinematic:BaitTug((Vector3.new(0, 1.6, 0)))

                local Haptics = rawget(p24.Controllers.Input, "Haptics")

                if Haptics and not Fight.auto then
                    Haptics:Pulse("Press")
                end

                local v13 = p24:View()

                if v13 then
                    v13:SetCatchFightCount(Fight.made)
                    v13:PunchCatchFight(1.04 + 0.050000000000000044 * Fight.progress)
                end

                if Fight.tick and not p24.Config.PolishConfig.C03.Enabled then
                    Fight.tick.PlaybackSpeed = 0.9 + 0.65 * Fight.progress
                    Fight.tick:Play()
                end

                if Fight.progress >= 1 then
                    p24:Finish(true)
                end
            end
        end
    end,
    Step = function(p25, p26) -- Step | line: 405
        local Fight = p25.Fight

        if not Fight then
            return
        end

        local elapsed = os.clock()
        local v14 = math.min(p26, 0.03333333333333333)

        if Fight.auto and Fight.nextAuto <= elapsed then
            Fight.nextAuto = elapsed + 0.14285714285714285 * (1 + (math.random() * 2 - 1) * 0.25)
            p25:Click()

            if not p25.Fight then
                return
            end
        end

        if not Fight.armedAt and elapsed - Fight.startedAt >= 5 then
            Fight.armedAt = elapsed
        end

        if Fight.armedAt then
            local v16 = elapsed - Fight.armedAt
            local v22 = Fight.decay * math.clamp(v16 / 0.6, 0, 1) * (math.clamp(v16 / 20, 0, 1) * 0.4 + 1 + math.max(v16 - 20, 0) * 1 / 10)

            Fight.progress = math.max(Fight.progress - v22 * v14, 0)

            local v15

            if (Fight.nextPull or 0) <= elapsed then
                Fight.nextPull = elapsed + 0.55
                v15 = Fight.fish and Fight.fish.dir or Vector3.new(0, 0, 0)
                p25.Cinematic:BaitTug(Vector3.new(0, -14, 0) + v15 * ((math.random() * 2 - 1) * 3))
            end
        end

        p25:Render(v14)

        if Fight.progress <= 0 and Fight.armedAt and elapsed - Fight.armedAt > 0.6 or p25:FightAge() >= 55 then
            p25:Finish(false)
        end
    end,
    Render = function(p27, p28) -- Render | line: 453
        local Fight = p27.Fight

        if not Fight then
            return
        end

        local v24 = (Fight.progress - Fight.shown) * 210 - Fight.fillVel * 24

        Fight.fillVel += v24 * p28

        local v25 = Fight.shown + Fight.fillVel * p28

        if v25 <= 0 then
            v25 = 0
            Fight.fillVel = 0
        elseif v25 >= 1 then
            v25 = 1
            Fight.fillVel = 0
        end

        Fight.shown = v25

        local v26 = p27:View()

        if v26 then
            v26:SetCatchFightArmed(Fight.armedAt ~= nil)
            v26:SetCatchFightFill(Fight.shown)
        end
    end,
    Teardown = function(p29) -- Teardown | line: 476
        local Fight = p29.Fight

        if not Fight then
            return nil
        end

        p29.Fight = nil
        p29:Unbind()

        if not p29.Cinematic.ReelRequested then
            p29.Cinematic.AimLocked = Fight.aimWasLocked == true
        end

        if Fight.tick then
            Fight.tick:Destroy()
        end

        if Fight.fish then
            p29.Sub.FishSchool:ReleaseFighter(Fight.fish)
        end

        return Fight
    end,
    Finish = function(p30, p31) -- Finish | line: 495
        local v27 = p30:Teardown()

        if not v27 then
            return
        end

        local v28 = p30:View()
        local C02 = p30.Config.PolishConfig.C02

        if p31 then
            if v28 then
                v28:SetCatchFightFill(1)
                v28:PunchCatchFight(1.16)
                v28:LandCatchFight()
            end

            local t4 = {}

            p30.HideToken = t4
            task.delay(if C02.Enabled then C02.WinHold else 0.22, function() -- line: 512
                -- upvalues: p30 (copy), t4 (copy)
                if p30.HideToken ~= t4 or p30.Fight then
                    return
                else
                    p30.HideToken = nil

                    local v30 = p30:View()

                    if v30 then
                        v30:HideCatchFight()
                    end
                end

                p30:HoldFooter(false)
                p30:HoldProds(false)
            end)
            p30.Sub.FishSchool:CompleteGrab(v27.fish, v27.made)
        else
            p30.HideToken = nil

            local fish = v27.fish

            if v28 and C02.Enabled and (not fish or not fish.boss) then
                v28:LoseCatchFight(v27.peak)

                local t5 = {}

                p30.HideToken = t5
                task.delay(C02.LossHold, function() -- line: 537
                    -- upvalues: p30 (copy), t5 (copy)
                    if p30.HideToken ~= t5 or p30.Fight then
                        return
                    else
                        p30.HideToken = nil

                        local v32 = p30:View()

                        if v32 then
                            v32:HideCatchFight()
                        end
                    end

                    p30:HoldFooter(false)
                    p30:HoldProds(false)
                end)
            else
                if v28 then
                    v28:HideCatchFight()
                end

                p30:HoldFooter(false)
                p30:HoldProds(false)
            end

            p30.Events.Client("FishHooked"):Fire(true, v27.index, "lost")

            if fish then
                fish.escaped = true
                p30.Sub.FishTag:Clear(fish)

                local Controllers

                if fish.boss then
                    p30.Sub.FishSchool:BossEscape(fish)
                    Controllers = p30.Controllers and p30.Controllers.Map and p30.Controllers.Map.BossEvent

                    if Controllers then
                        Controllers:OnEscape()
                    end
                end
            end

            p30.Modules.Sound.Play("Error")
        end
    end,
    Stop = function(p32) -- Stop | line: 576
        local v33 = p32:Teardown()

        if not v33 then
            return
        end

        p32.HideToken = nil
        p32.Events.Client("FishHooked"):Fire(true, v33.index, "lost")

        local v34 = p32:View()

        if v34 then
            v34:HideCatchFight()
        end

        p32:HoldFooter(false)
        p32:HoldProds(false)
    end
}
