-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local IceRewardsConfig = require(ReplicatedStorage.Shared.Config.IceRewardsConfig)
local PetConfig = require(ReplicatedStorage.Shared.Config.PetConfig)
local t1 = {}

function t1.Start(p1, p2) -- line: 20
    -- upvalues: RunService (copy), IceRewardsConfig (copy), PetConfig (copy), t1 (copy)
    p1:Stop()

    local Interactable = p2:FindFirstChild("Interactable")
    local IceRewards = Interactable and Interactable:FindFirstChild("IceRewards")
    local A_06 = IceRewards and IceRewards:FindFirstChild("A_06")
    local ProximityAttachment = A_06 and A_06:FindFirstChild("ProximityAttachment")

    if not ProximityAttachment then
        warn(string.format("ice_rewards_no_npc: %s.Interactable.%s.%s.ProximityAttachment", p2.Name, "IceRewards", "A_06"))

        return
    end

    p1.RewardsPrompt = p1.Modules.Interaction.Proximity.Create(function() -- line: 30
        -- upvalues: p1 (copy)
        if p1.Mode == "Walking" then
            p1.UI:Open("IceRewards")
        end
    end, {
        Name = "IceRewardsProximity",
        MaxActivationDistance = 12,
        ActionText = "Rewards",
        ObjectText = "Ice Rewards",
        Parent = ProximityAttachment,
        HighlightParent = IceRewards
    })

    local AnimationController = IceRewards:FindFirstChildOfClass("AnimationController")
    local v1 = PetConfig.Animations.Mammoth and PetConfig.Animations.Mammoth.Idle

    if AnimationController and v1 then
        local v2 = AnimationController:FindFirstChildOfClass("Animator") or Instance.new("Animator")

        v2.Parent = AnimationController

        if p1.RewardsIdleAnimator ~= v2 then
            local Animation = Instance.new("Animation")

            Animation.AnimationId = v1
            p1.RewardsIdleTrack = v2:LoadAnimation(Animation)
            p1.RewardsIdleTrack.Looped = true
            p1.RewardsIdleAnimator = v2
        end

        p1.RewardsIdleTrack:Play()
        p1.RewardsTrack = p1.RewardsIdleTrack
    end

    local TitleAttachment = A_06:FindFirstChild("TitleAttachment")
    local Title = TitleAttachment and TitleAttachment:FindFirstChild("Title")
    local Alert = Title and Title:FindFirstChild("Alert")

    if Alert and Alert:IsA("GuiObject") then
        p1.RewardsAlert = Alert
        p1.RewardsAlertBase = Alert.Position
    end

    p1:PaintRewardsAlert()
    p1.RewardsBob = RunService.RenderStepped:Connect(function() -- line: 67
        -- upvalues: p1 (copy)
        local RewardsAlert = p1.RewardsAlert

        if not (RewardsAlert and RewardsAlert.Visible) then
            return
        end

        RewardsAlert.Position = p1.RewardsAlertBase + UDim2.fromScale(0, math.sin(os.clock() * 3) * 0.08)
    end)

    if not rawget(t1, "Listening") then
        t1.Listening = true

        for _, v4 in ipairs({
                IceRewardsConfig.EarnedKey,
                IceRewardsConfig.ClaimedKey
            }) do
            p1.PlayerData:OnUpdate(v4, function() -- line: 76
                -- upvalues: p1 (copy)
                p1:PaintRewardsAlert()
            end)
        end
    end
end

function t1.PaintRewardsAlert(p3) -- line: 83
    -- upvalues: IceRewardsConfig (copy)
    if p3.RewardsAlert then
        p3.RewardsAlert.Visible = IceRewardsConfig.Claimable(p3.PlayerData:Get()) > 0
    end
end

function t1.Stop(p4) -- line: 89
    if p4.RewardsPrompt then
        p4.RewardsPrompt.Clear()
        p4.RewardsPrompt = nil
    end

    if p4.RewardsTrack then
        p4.RewardsTrack:Stop()
        p4.RewardsTrack = nil
    end

    if p4.RewardsBob then
        p4.RewardsBob:Disconnect()
        p4.RewardsBob = nil
    end

    if p4.RewardsAlert then
        p4.RewardsAlert.Position = p4.RewardsAlertBase
    end

    p4.RewardsAlert = nil
    p4.RewardsAlertBase = nil
end

return t1
