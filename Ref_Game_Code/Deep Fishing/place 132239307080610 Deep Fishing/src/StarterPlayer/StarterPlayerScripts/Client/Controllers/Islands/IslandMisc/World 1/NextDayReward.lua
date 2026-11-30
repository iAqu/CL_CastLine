-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local NextDayRewardConfig = require(game.ReplicatedStorage.Shared.Config.NextDayRewardConfig)

return {
    Clear = function(p1) -- Clear | line: 11
        if p1.Prompt then
            p1.Prompt.Clear()
            p1.Prompt = nil
        end

        p1.TimerLabel = nil
        p1.CaptionGui = nil
        p1.TimerColor = nil
        p1.Ready = nil
    end,
    IsClaimed = function(p2) -- IsClaimed | line: 22
        local v1 = p2.PlayerData:Get()

        return v1 ~= nil and v1.IsNextDayRewardClaimed == true
    end,
    SecondsLeft = function(p3) -- SecondsLeft | line: 27
        -- upvalues: Time (copy), NextDayRewardConfig (copy)
        local v2 = p3.PlayerData:Get()
        local NextDayRewardAt = v2 and v2.NextDayRewardAt or 0

        if NextDayRewardAt == 0 then
            return NextDayRewardConfig.WaitSeconds
        end

        return (math.max(NextDayRewardConfig.WaitSeconds - (Time.Now() - NextDayRewardAt), 0))
    end,
    Remove = function(_, p5) -- Remove | line: 36
        local Interactable = p5:FindFirstChild("Interactable")
        local NextDayReward = Interactable and Interactable:FindFirstChild("NextDayReward")

        if not NextDayReward then
            return
        end

        local Reference = NextDayReward:FindFirstChild("Reference")

        if Reference and Reference:IsA("ObjectValue") and Reference.Value then
            Reference.Value:Destroy()
        end

        NextDayReward:Destroy()
    end,
    Refresh = function(p6) -- Refresh | line: 50
        local v4 = p6:SecondsLeft()
        local v5 = v4 <= 0

        if p6.Prompt and p6.Prompt.Instance and v5 ~= p6.Ready then
            p6.Modules.Interaction.Proximity.SetEnabled(p6.Prompt.Instance, v5)
        end

        p6.Ready = v5

        if p6.TimerLabel then
            if v5 then
                p6.TimerLabel.Text = "Claim!"
                p6.TimerLabel.TextColor3 = p6.Content.Colors:GetPlain("Green")
            else
                local v7 = math.max(math.floor(v4), 0)

                p6.TimerLabel.Text = string.format("%dh %02dm %02ds", v7 // 3600, v7 % 3600 // 60, v7 % 60)

                if p6.TimerColor then
                    p6.TimerLabel.TextColor3 = p6.TimerColor
                end
            end
        end

        if p6.CaptionGui then
            p6.CaptionGui.Enabled = not v5
        end
    end,
    Bind = function(p7, p8) -- Bind | line: 77
        -- upvalues: NextDayRewardConfig (copy)
        p7:Clear()

        if p7:IsClaimed() then
            p7:Remove(p8)
        else
            local Interactable = p8:FindFirstChild("Interactable")
            local NextDayReward = Interactable and Interactable:FindFirstChild("NextDayReward")
            local v8 = NextDayReward and (NextDayReward.PrimaryPart or NextDayReward:FindFirstChild("Hitbox"))

            if v8 then
                p7.Prompt = p7.Modules.Interaction.Proximity.Create(function() -- line: 92
                    -- upvalues: p7 (copy)
                    p7.Events.Client("NextDayReward"):Fire(true)
                end, {
                    Name = "NextDayRewardPrompt",
                    ActionText = "Claim",
                    MaxActivationDistance = 10,
                    ObjectText = NextDayRewardConfig.RewardName,
                    Parent = v8,
                    HighlightParent = NextDayReward
                })

                local v9 = NextDayReward:FindFirstChild("HumanoidRootPart") or v8
                local TimerAttachment = v9:FindFirstChild("TimerAttachment")
                local BillboardGui = TimerAttachment and TimerAttachment:FindFirstChild("BillboardGui")

                p7.TimerLabel = BillboardGui and BillboardGui:FindFirstChild("TextLabel")
                p7.TimerColor = p7.TimerLabel and p7.TimerLabel.TextColor3

                local Attachment = v9:FindFirstChild("Attachment")

                p7.CaptionGui = Attachment and Attachment:FindFirstChild("BillboardGui")
                p7:Refresh()
            end
        end
    end,
    EnsureWatch = function(p9) -- EnsureWatch | line: 115
        if p9.Watching then
            return
        end

        p9.Watching = true
        p9.PlayerData:OnUpdate("IsNextDayRewardClaimed", function(p10) -- line: 121
            -- upvalues: p9 (copy)
            if not p10 then
                return
            end

            p9:Clear()

            local v10 = p9.Modules.World.WorldFolder.Get()

            if v10 then
                p9:Remove(v10)
            end
        end)
    end,
    Start = function(p11, p12) -- Start | line: 133
        p11:EnsureWatch()
        p11:Bind(p12)

        if p11.PollThread then
            task.cancel(p11.PollThread)
        end

        p11.PollThread = task.spawn(function() -- line: 140
            -- upvalues: p11 (copy)
            while true do
                task.wait(1)
                p11:Refresh()
            end
        end)
    end,
    Stop = function(p13) -- Stop | line: 148
        if p13.PollThread then
            task.cancel(p13.PollThread)
            p13.PollThread = nil
        end

        p13:Clear()
    end
}
