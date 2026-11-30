-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local t1 = {
    "Interactable",
    "Workbench",
    "Tabletop",
    "PromptAttachment"
}
local t2 = {
    "Interactable",
    "Workbench"
}
local t3 = {
    Missing = "Missing some items",
    Owned = "You already own this key",
    Busy = "Already crafting! Collect or skip it first",
    NotReady = "Your craft isn't finished yet",
    Locked = "Unlock the Workbench first"
}

return {
    Panel = function(p1) -- Panel | line: 32
        return p1.UI:Get("Crafting")
    end,
    Trigger = function(p2) -- Trigger | line: 36
        local v1 = p2:Panel()

        if v1 and not v1:IsOpened() then
            v1:Open()
        end
    end,
    OutputName = function(p3, p4) -- OutputName | line: 43
        local v2 = p3.Config.CraftingConfig.Get(p4)

        if not v2 then
            return "craft"
        end

        local Category = p3.Content.Item:GetCategory(v2.Output.Type)
        local v3 = Category and Category:Get(v2.Output.Name, true)

        return v3 and v3.UIName or v2.Output.Name
    end,
    OnStarted = function(p5, _) -- OnStarted | line: 53
        local v4 = p5:Panel()

        if v4 then
            v4:ClearBusy()
        end
    end,
    OnCrafted = function(p7, p8) -- OnCrafted | line: 60
        local v5 = p7:Panel()

        if v5 and v5.Shown then
            v5:PlayCrafted(p8)

            return
        end

        if v5 then
            v5:ClearBusy()
        end

        if type(p8) == "table" then
            p7.Utils.Messaging.Notification({
                Style = "Success",
                Duration = 6,
                Text = string.format("+%d <font color=\"#FFC800\">%s</font> crafted!", tonumber(p8.Count) or 1, p7:OutputName(p8.Id))
            })
        end
    end,
    OnDenied = function(p9, p10) -- OnDenied | line: 78
        -- upvalues: t3 (copy)
        local v6 = p9:Panel()

        if v6 then
            v6:ClearBusy()
        end

        local v7 = t3[p10]

        if v7 then
            p9.Utils.Messaging.Notification({
                Style = "Error",
                Duration = 3,
                Text = v7
            })
        end
    end,
    CheckJob = function(p11) -- CheckJob | line: 93
        for _, v8 in pairs(p11.Config.CraftingConfig.Jobs(p11.PlayerData:Get())) do
            p11:CheckOne(v8)
        end
    end,
    CheckOne = function(p12, p13) -- CheckOne | line: 99
        -- upvalues: Exact (copy)
        local v10 = tostring(p13.Id) .. ":" .. tostring(p13.ReadyAt)
        local v11 = (tonumber(p13.ReadyAt) or 0) - Exact()

        if v11 > 0 then
            if not p12.Waiting[v10] then
                p12.Waiting[v10] = true
                task.delay(v11 + 0.25, function() -- line: 105
                    -- upvalues: p12 (copy), v10 (copy)
                    if p12.Waiting[v10] then
                        p12.Waiting[v10] = nil
                        p12:CheckJob()
                    end
                end)
            end
        elseif not p12.Announced[v10] then
            p12.Announced[v10] = true

            if not (os.clock() < p12.QuietUntil) then
                local v12 = tonumber(p13.Count) or 1
                local v13 = p12:OutputName(p13.Id)
                local P12 = p12.Config.PolishConfig.P12
                local Notification = p12.Utils.Messaging.Notification
                local t6 = {
                    Style = "Success",
                    Duration = 6
                }
                local format = string.format
                local v14 = "<font color=\"#FFC800\">%s</font> is ready! Collect it at the Workbench"

                if v12 > 1 then
                    v13 = string.format("%dx %s", v12, v13)
                end

                t6.Text = format(v14, v13)
                t6.Sound = if P12.Enabled then P12.Sting else nil
                Notification(t6)
            end

            p12:RefreshSign()
        end
    end,
    RefreshSign = function(p14) -- RefreshSign | line: 134
        -- upvalues: Exact (copy), t1 (copy)
        local P12 = p14.Config.PolishConfig.P12
        local v15 = Exact()
        local v16 = false

        if P12.Enabled then
            for _, v17 in pairs(p14.Config.CraftingConfig.Jobs(p14.PlayerData:Get())) do
                if (tonumber(v17.ReadyAt) or 1e999) <= v15 then
                    v16 = true
                    break
                end

                v16 = false
            end
        end

        local v18 = if v16 then p14.Modules.World.WorldFolder.Path(t1) else nil
        local Sign = p14.Sign

        if Sign and (not v18 or Sign.Gui.Parent ~= v18) then
            for _, v19 in ipairs(Sign.Tweens) do
                v19:Cancel()
            end

            Sign.Gui:Destroy()
            p14.Sign = nil
        end

        if v18 and not p14.Sign then
            p14:ShowSign(v18)
        end
    end,
    ShowSign = function(p15, p16) -- ShowSign | line: 160
        -- upvalues: TweenService (copy), ReplicatedStorage (copy)
        local P12 = p15.Config.PolishConfig.P12
        local v20 = ReplicatedStorage.Prefabs.World:FindFirstChild("AffordSign", true) or workspace:FindFirstChild("AffordSign", true)
        local BillboardGui = v20 and v20:FindFirstChildOfClass("BillboardGui")

        if not BillboardGui then
            return
        end

        local clone = BillboardGui:Clone()

        clone.Name = "CraftReadySign"
        clone.StudsOffset = Vector3.new(0, P12.SignAbove, 0)
        clone.Size = UDim2.fromScale(P12.SignSize, P12.SignSize)
        clone.Enabled = true
        clone.Parent = p16

        local Size, StudsOffset = clone.Size, clone.StudsOffset
        local tween = TweenService:Create(clone, TweenInfo.new(P12.PulseTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Size = UDim2.fromScale(Size.X.Scale * P12.PulseScale, Size.Y.Scale * P12.PulseScale)
        })
        local tween2 = TweenService:Create(clone, TweenInfo.new(P12.BobTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            StudsOffset = StudsOffset + Vector3.new(0, P12.Bob, 0)
        })

        tween:Play()
        tween2:Play()
        p15.Sign = {
            Gui = clone,
            Tweens = { tween, tween2 }
        }
    end,
    OnJobUpdate = function(p17) -- OnJobUpdate | line: 185
        if not p17.JobSeen then
            local v22 = p17.PlayerData:Get()

            if type(v22) ~= "table" or v22.CraftJobs == nil and v22.CraftJob == nil then
                return
            end

            p17.JobSeen = true
            p17.QuietUntil = os.clock() + 30
        end

        p17:CheckJob()
        p17:RefreshSign()
    end,
    Clear = function(p18) -- Clear | line: 198
        if p18.Prompt then
            p18.Prompt.Clear()
            p18.Prompt = nil
        end
    end,
    Locked = function(p19) -- Locked | line: 205
        local v23 = p19.PlayerData:Get()

        return v23 ~= nil and v23.WorkbenchUnlocked == false
    end,
    Blackout = function(p20) -- Blackout | line: 210
        -- upvalues: t2 (copy)
        local v24 = p20.Modules.World.WorldFolder.Path(t2)
        local BlackoutHighlight = v24 and v24:FindFirstChild("BlackoutHighlight")

        return if BlackoutHighlight and BlackoutHighlight:IsA("Highlight") then BlackoutHighlight else nil
    end,
    TitleLabel = function(p21) -- TitleLabel | line: 219
        -- upvalues: t2 (copy)
        local v25 = p21.Modules.World.WorldFolder.Path(t2)
        local Attachment = v25 and v25:FindFirstChild("Attachment")
        local BillboardGui = Attachment and Attachment:FindFirstChildWhichIsA("BillboardGui")
        local Title = BillboardGui and BillboardGui:FindFirstChild("Title")

        return if Title and Title:IsA("TextLabel") then Title else nil
    end,
    ApplyLock = function(p22, p23) -- ApplyLock | line: 230
        local v26 = p22:TitleLabel()

        if v26 then
            if p22.TitleSource ~= v26 then
                p22.TitleSource = v26
                p22.TitleText = v26.Text
            end

            if p23 then
                v26.Text = "Unlock Me!"
            else
                v26.Text = p22.TitleText
            end
        end

        local v27 = p22:Blackout()

        if v27 then
            v27.Enabled = p23
        end
    end,
    PromptOptions = function(_, p25, p26) -- PromptOptions | line: 245
        return {
            Name = "WorkbenchProximity",
            MaxActivationDistance = 12,
            ObjectText = "Workbench",
            Parent = p25,
            ActionText = p26
        }
    end,
    BindCraft = function(p27, p28) -- BindCraft | line: 255
        p27.Prompt = p27.Modules.Interaction.Proximity.Create(function() -- line: 256
            -- upvalues: p27 (copy)
            p27:Trigger()
        end, p27:PromptOptions(p28, "Craft"))
    end,
    BindUnlock = function(p29, p30) -- BindUnlock | line: 261
        local Proximity = p29.Modules.Interaction.Proximity

        p29.Prompt = Proximity.Create(function(p31) -- line: 263
            -- upvalues: p29 (copy), Proximity (copy)
            Proximity.SetEnabled(p31.Instance, false)
            p29.Events.Client("Craft"):Fire(true, "Unlock")
            task.delay(3, function() -- line: 266
                -- upvalues: p29 (copy), Proximity (copy)
                local Prompt = p29.Prompt

                if Prompt and Prompt.Instance and Prompt.Instance.Parent and p29:Locked() then
                    Proximity.SetEnabled(Prompt.Instance, true)
                end
            end)
        end, p29:PromptOptions(p30, "Unlock"))
    end,
    Unlock = function(p32) -- Unlock | line: 275
        -- upvalues: t1 (copy)
        local v28 = p32.Modules.World.WorldFolder.Path(t1)

        if not v28 then
            return
        end

        p32:Clear()
        p32:BindCraft(v28)

        local v29 = p32:Blackout()

        if v29 then
            p32.Modules.World.LockVisual.FadeBlackout(v29)
        end

        local v30 = p32:TitleLabel()

        if v30 and p32.TitleText then
            p32.Modules.World.LockVisual.SwapText(v30, p32.TitleText)
        end

        p32.Modules.Sound.Play("Magic_Explosion")
    end,
    Bind = function(p33) -- Bind | line: 293
        -- upvalues: t1 (copy)
        p33:Clear()

        local v31 = p33.Modules.World.WorldFolder.Path(t1)

        if not v31 then
            return
        end

        local v32 = p33:Locked()

        p33:ApplyLock(v32)

        if v32 then
            p33:BindUnlock(v31)
        else
            p33:BindCraft(v31)
        end

        p33:RefreshSign()
    end,
    Init = function(p34) -- Init | line: 309
        p34.Prompt = nil
        p34.Waiting = {}
        p34.Announced = {}
        p34.JobSeen = false
        p34.QuietUntil = 1e999
        p34.Controllers.Map:OnWorldReady(function() -- line: 315
            -- upvalues: p34 (copy)
            p34:Bind()
        end)

        for _, v33 in ipairs({ "CraftJobs", "CraftJob" }) do
            p34.PlayerData:OnUpdate(v33, function() -- line: 319
                -- upvalues: p34 (copy)
                p34:OnJobUpdate()
            end)
        end

        p34.PlayerData:OnUpdate("WorkbenchUnlocked", function(p35) -- line: 323
            -- upvalues: p34 (copy)
            local UnlockSeen = p34.UnlockSeen

            p34.UnlockSeen = p35

            if UnlockSeen == false and p35 ~= false then
                p34:Unlock()
            end
        end)
    end
}
