-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local t2 = {
    PC = "click",
    Mobile = "tap",
    Console = "press A"
}

return {
    ShopPanel = function(_) -- ShopPanel | line: 33
        -- upvalues: Players (copy)
        local Interfaces = Players.LocalPlayer.PlayerGui:FindFirstChild("Interfaces")
        local Baits = Interfaces and Interfaces:FindFirstChild("Baits")

        return if Baits and Baits:IsA("GuiObject") then Baits else nil
    end,
    LineState = function(p2) -- LineState | line: 39
        local v1 = p2.PlayerData:Get()
        local v2 = v1 and v1.Quests

        return v2 and v2.Line
    end,
    ActiveBaitQuest = function(p3) -- ActiveBaitQuest | line: 47
        local v3 = p3:LineState()

        if v3 then
            local QuestsConfig = p3.Config.QuestsConfig

            for _, v4 in ipairs(QuestsConfig.ActiveLineIds(v3, p3.Config.MomentsConfig.IsCalm(p3.PlayerData:Get()))) do
                local v5 = QuestsConfig.LineQuest(v4)

                if v5 and v5.Type == "UseBaits" then
                    return v4
                end
            end
        end

        return nil
    end,
    HoldingBait = function(p4) -- HoldingBait | line: 63
        if p4.Config.PolishConfig.P01.Enabled and p4:ActiveBaitQuest() then
            local v6 = p4.PlayerData:Get()

            if next(v6 and v6.ActiveBaits or {}) == nil then
                for v7, v8 in pairs(v6 and v6.Inventory or {}) do
                    if type(v8) == "table" and v8.Type == "Bait" and (v8.Data and v8.Data.Amount or 1) > 0 then
                        return v7
                    end
                end
            end

            return nil
        end

        return nil
    end,
    UseTarget = function(_, p6) -- UseTarget | line: 79
        -- upvalues: Players (copy)
        local PlayerGui = Players.LocalPlayer.PlayerGui
        local HUD = PlayerGui:FindFirstChild("HUD")
        local Footer = HUD and HUD:FindFirstChild("Footer")
        local Hotbar = Footer and Footer:FindFirstChild("Hotbar")
        local v9 = Hotbar and Hotbar:FindFirstChild(p6)

        if v9 and v9:IsA("GuiObject") and v9.Visible then
            return v9
        end

        local Interfaces = PlayerGui:FindFirstChild("Interfaces")
        local Inventory = Interfaces and Interfaces:FindFirstChild("Inventory")

        if Inventory and Inventory:IsA("GuiObject") and Inventory.Visible then
            local Content = Inventory:FindFirstChild("Content")
            local Baits = Content and Content:FindFirstChild("Baits")

            if Baits and Baits:IsA("GuiObject") and Baits.Visible then
                local v10 = Baits:FindFirstChild(p6, true)
                local v11 = v10 and v10:FindFirstChild("MainButton", true)

                return if v11 and v11:IsA("GuiObject") then v11 else nil
            end

            local Header = Inventory:FindFirstChild("Header")
            local Buttons = Header and Header:FindFirstChild("Buttons")
            local Baits2 = Buttons and Buttons:FindFirstChild("Baits")

            return if Baits2 and Baits2:IsA("GuiObject") then Baits2 else nil
        end

        local Inventory2 = Hotbar and Hotbar:FindFirstChild("Inventory")

        return if Inventory2 and Inventory2:IsA("GuiObject") then Inventory2 else nil
    end,
    HintReady = function(p7, p8) -- HintReady | line: 109
        local P01 = p7.Config.PolishConfig.P01

        if p8 then
            p7._castSeen = true
        end

        if os.clock() - p7._joinedAt >= P01.JoinDelay then
            return p7._castSeen or not P01.AfterCast
        end

        return false
    end,
    UpdateBaitHint = function(p9, p10, p11, p12) -- UpdateBaitHint | line: 117
        -- upvalues: t2 (copy)
        local UserGuide = p9.Controllers.UserGuide
        local v12 = p9:HintReady(p10)
        local v13 = p9:ActiveBaitQuest()
        local HintSeconds = p9.Config.PolishConfig.P01.HintSeconds
        local v14 = v13 and p9._hintShown[v13] or 0
        local v15 = HintSeconds ~= nil and HintSeconds <= v14
        local v16 = if p11 and v12 and not p10 and not v15 then p9:UseTarget(p11) else nil

        if (v16 or false) ~= p9._hintTarget then
            UserGuide:StopPulse("BaitGuideUse")
            p9._hintTarget = v16 or false
        end

        if not v16 then
            return
        end

        if v13 then
            p9._hintShown[v13] = v14 + p12
        end

        UserGuide:Pulse("BaitGuideUse", function() -- line: 137
            -- upvalues: v16 (copy)
            return v16
        end)

        if not v13 or p9._tipped[v13] then
            return
        end

        p9._tipped[v13] = true

        local P01 = p9.Config.PolishConfig.P01

        p9.Utils.Messaging.Notification({
            Text = string.format(P01.TipFormat, t2[p9.Modules.Interaction.Device:Get()] or "click"),
            Duration = P01.TipDuration
        })
    end,
    BeamTarget = function(p13) -- BeamTarget | line: 151
        local v17 = p13.Modules.World.WorldFolder.Get()
        local Map = v17 and v17:FindFirstChild("Map")
        local Baits = Map and Map:FindFirstChild("Baits")
        local v18 = Baits and Baits:FindFirstChild("BeamAnchor", true)

        if v18 and v18:IsA("Attachment") then
            return v18.WorldCFrame.Position
        end

        local Baits2 = p13.Modules.World.WorldFolder.Interactable("Baits")

        return if Baits2 and Baits2:IsA("BasePart") then Baits2.Position - Vector3.new(0, Baits2.Size.Y / 2 - 3, 0) else nil
    end,
    StopBeam = function(p14) -- StopBeam | line: 167
        if p14._beam then
            p14._beam = nil
            p14.Controllers.UserGuide:ClearPath("BaitGuide")
        end
    end,
    StartBeam = function(p15) -- StartBeam | line: 175
        local v20 = p15:BeamTarget()

        if not v20 then
            return false
        end

        local UserGuide = p15.Controllers.UserGuide

        UserGuide:PathTo("BaitGuide", v20, false)

        if not UserGuide:HasPath("BaitGuide") then
            return false
        end

        p15._beam = {
            Shown = 0
        }

        return true
    end,
    UpdateBeam = function(p16, p17, p18, p19, p20) -- UpdateBeam | line: 192
        local v21 = p16:ActiveBaitQuest()

        if p19 and next(p16._guided) then
            p16.Controllers.UserGuide:ReportGuide("Bait", "Done")
        end

        if p20 then
            p16:StopBeam()
        else
            local _beam = p16._beam

            if _beam then
                local UserGuide = p16.Controllers.UserGuide

                if v21 ~= nil and not p19 and UserGuide:HasPath("BaitGuide") then
                    UserGuide:PathVisible("BaitGuide", not p18)

                    if not p18 then
                        _beam.Shown += p17

                        if _beam.Shown >= (p16.Config.PolishConfig.P01.BeamSeconds or 20) then
                            p16:StopBeam()
                        end
                    end

                    return
                end

                p16:StopBeam()
            elseif v21 ~= nil and not p16._guided[v21] and not p18 and not p19 and not (os.clock() - p16._joinedAt < 20) and p16:StartBeam() then
                p16._guided[v21] = true
                p16.Controllers.UserGuide:ReportGuide("Bait", "Shown")
            end
        end
    end,
    SignGui = function(p21) -- SignGui | line: 231
        local v22 = p21.Modules.World.WorldFolder.Get()
        local Map = v22 and v22:FindFirstChild("Map")
        local Baits = Map and Map:FindFirstChild("Baits")
        local Attachment = Baits and Baits:FindFirstChild("Attachment")
        local BillboardGui = Attachment and Attachment:FindFirstChild("BillboardGui")

        return if BillboardGui and BillboardGui:IsA("BillboardGui") then BillboardGui else nil
    end,
    HideSign = function(p22) -- HideSign | line: 240
        local _sign = p22._sign

        if not _sign then
            return
        end

        p22._sign = nil

        for _, v23 in ipairs(_sign.Tweens) do
            v23:Cancel()
        end

        _sign.Gui.Size = _sign.Size
        _sign.Gui.StudsOffset = _sign.Offset
        _sign.Gui.Enabled = false
    end,
    ShowSign = function(p23) -- ShowSign | line: 254
        -- upvalues: TweenService (copy)
        local v24 = p23:SignGui()

        if not v24 then
            return
        end

        local Size, StudsOffset = v24.Size, v24.StudsOffset

        v24.Enabled = true

        local tween = TweenService:Create(v24, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Size = UDim2.new(Size.X.Scale * 1.35, Size.X.Offset * 1.35, Size.Y.Scale * 1.35, Size.Y.Offset * 1.35)
        })
        local tween2 = TweenService:Create(v24, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            StudsOffset = StudsOffset + Vector3.new(0, 1.5, 0)
        })

        tween:Play()
        tween2:Play()
        p23._sign = {
            Gui = v24,
            Size = Size,
            Offset = StudsOffset,
            Tweens = { tween, tween2 }
        }
    end,
    UpdateSign = function(p24, p25) -- UpdateSign | line: 290
        if p24._shopOpened then
            return
        end

        if p25 then
            p24._shopOpened = true
            p24:HideSign()
        elseif p24._sign then
            if not p24._sign.Gui.Parent then
                p24._sign = nil
            end
        elseif not (os.clock() - p24._joinedAt < 480) then
            local v25 = p24:LineState()

            if v25 and not p24.Config.MomentsConfig.IsCalm(p24.PlayerData:Get()) then
                local v26 = true

                for _, v27 in ipairs(p24.Config.QuestsConfig.Line) do
                    if v27.Type == "UseBaits" then
                        if not v25[v27.Id] or not v25[v27.Id].Done then
                            v26 = false
                            break
                        end
                    end
                end

                if not v26 then
                    p24:ShowSign()
                end
            end
        end
    end,
    Init = function(p26) -- Init | line: 333
        -- upvalues: RunService (copy)
        p26._joinedAt = os.clock()
        p26._guided = {}
        p26._beam = nil
        p26._sign = nil
        p26._shopOpened = false
        p26._tipped = {}
        p26._hintShown = {}
        p26._hintTarget = false
        p26._castSeen = false

        local n1 = 0

        RunService.Heartbeat:Connect(function(p27) -- line: 345
            -- upvalues: p26 (copy), n1 (ref)
            n1 += p27

            if n1 < 0.5 then
                return
            end

            local v28 = n1

            n1 = 0

            local ThrowCinematic = p26.Controllers.ThrowCinematic
            local v29 = ThrowCinematic ~= nil and ThrowCinematic.Active == true
            local v30 = p26:ShopPanel()
            local v31 = v30 ~= nil and v30.Visible
            local v32 = p26:HoldingBait()

            p26:UpdateSign(v31)
            p26:UpdateBeam(v28, v29, v31, v32)
            p26:UpdateBaitHint(v29, v32, v28)
        end)
    end
}
