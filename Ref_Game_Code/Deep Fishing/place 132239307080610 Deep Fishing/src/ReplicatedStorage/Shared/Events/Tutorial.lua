-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local AnalyticsService = game:GetService("AnalyticsService")
local WorldFolder = require(game.ReplicatedStorage.Shared.Modules.World.WorldFolder)
local MoneyLib = require(game:GetService("ReplicatedStorage").Shared.Vendors.MoneyLib)

local function formatNumber(p1) -- line: 18
    -- upvalues: MoneyLib (copy)
    return MoneyLib.DealWithPoints((math.floor(p1)))
end

local function action(p2) -- line: 31
    return string.format("<font color=\"%s\">%s</font>", "#FFC800", p2)
end

local function money(p3) -- line: 35
    return string.format("<font color=\"%s\">%s</font>", "#78EB78", p3)
end

local t1 = {
    {
        Funnel = 2,
        Name = "Started Tutorial"
    },
    {
        Funnel = 3,
        Name = "Reached Pier"
    },
    {
        Funnel = 5,
        Name = "First Throw"
    },
    {
        Funnel = 6,
        Name = "First Catch"
    },
    {
        Funnel = 9,
        Name = "First Sale"
    },
    {
        Funnel = 10,
        Name = "Upgraded Strength"
    },
    {
        Funnel = 11,
        Name = "Caught Three"
    },
    {
        Funnel = 12,
        Name = "Bought Rod (Complete)"
    }
}
local t2 = {
    "Head to the Pier",
    "Cast the rod",
    "Catch a fish",
    "Sell to the Merchant",
    "Upgrade Strength",
    "Catch 3 fish",
    "Buy a Rod"
}

local function nearTutorialMerchant(p4) -- line: 107
    -- upvalues: WorldFolder (copy)
    local Character = p4.Character
    local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return false
    end

    local NPC_Sell = WorldFolder.Interactable("NPC_Sell")
    local Tutorial = NPC_Sell and NPC_Sell:FindFirstChild("Tutorial")
    local Position

    if Tutorial and Tutorial:IsA("Attachment") then
        Position = Tutorial.WorldCFrame.Position

        return (HumanoidRootPart.Position - Position).Magnitude <= 30
    end

    if Tutorial and Tutorial:IsA("BasePart") then
        Position = Tutorial.Position

        return (HumanoidRootPart.Position - Position).Magnitude <= 30
    end

    return true
end

local t3 = {
    EquippedRod = {
        Step = 2,
        Funnel = 4,
        Name = "Equipped Rod",
        Validate = function(p5) -- Validate | line: 132
            local Character = p5.Character
            local Tool = Character and Character:FindFirstChildOfClass("Tool")

            return Tool ~= nil and Tool.Name:find("Rod", 1, true) ~= nil
        end
    },
    ReachedMerchant = {
        Step = 4,
        Funnel = 7,
        Name = "Reached Merchant",
        Validate = nearTutorialMerchant
    },
    OpenedSellDialog = {
        Step = 4,
        Funnel = 8,
        Name = "Opened Sell Dialog",
        Validate = nearTutorialMerchant
    }
}
local t4 = {}

table.insert(t4, 1)
table.insert(t4, 2)
table.insert(t4, 3)
table.insert(t4, 4)
table.insert(t4, 5)
table.insert(t4, 6)
table.insert(t4, 7)
table.insert(t4, 8)

local v1

local function logFunnelStep(p6, p7, p8) -- line: 168
    -- upvalues: Players (copy), AnalyticsService (copy), v1 (ref)
    if p6:IsDescendantOf(Players) then
        local LogOnboardingFunnelStepEvent = AnalyticsService.LogOnboardingFunnelStepEvent
        local v2 = "Tutorial_#6_" .. p8

        pcall(LogOnboardingFunnelStepEvent, AnalyticsService, p6, p7, v2)

        if v1 then
            local v3 = v1

            pcall(v3, p6, p8)
        end
    end
end

local t5 = {}

function t5.Describe(p9) -- line: 192
    -- upvalues: t2 (copy)
    if type(p9) ~= "number" or p9 >= 100 then
        return nil
    end

    if p9 < 1 then
        return string.format("[0/%d] Starting", 7)
    end

    return string.format("[%d/%d] %s", p9, 7, t2[p9] or "?")
end

function t5.Normalize(p10) -- line: 222
    if type(p10) ~= "number" or p10 ~= p10 then
        return -1
    end

    if p10 >= 8 then
        return 100
    end

    if p10 < 1 then
        return -1
    end

    return (math.floor(p10))
end

function t5.IsDone(p11) -- line: 238
    -- upvalues: t5 (copy)
    return t5.Normalize(p11) >= 100
end

function t5.GiftVariant(p12) -- line: 243
    local Experiments = p12.Data.Experiments

    if type(Experiments) == "table" then
        return Experiments.TutorialGift == true
    end

    return false
end

function t5.ArmGift(p13) -- line: 250
    p13.Data.TutorialGift = 1
    p13:Replicate({
        TutorialGift = 1
    })
end

function t5.OpenGift(p14, p15) -- line: 260
    -- upvalues: t5 (copy)
    local ProfileStore = p14.Server.ProfileStore
    local Profile = ProfileStore:GetProfile(p15)

    if not Profile or Profile.Data.TutorialGift ~= 1 then
        return
    end

    Profile.Data.TutorialGift = 2
    Profile:Replicate({
        TutorialGift = 2
    })

    local v4 = type(Profile.Data.Potions) == "table" and Profile.Data.Potions.Coins or nil

    local function v5() -- line: 271
        -- upvalues: p14 (copy), p15 (copy)
        p14.Server.Controllers.Economy.Reward:BulkGrand(p15, {
            {
                Type = "Potion",
                Name = "Coins",
                Instant = true
            }
        })
    end

    local ok, result = pcall(v5)
    local Coins = type(Profile.Data.Potions) == "table" and Profile.Data.Potions.Coins or nil

    if Coins ~= nil and Coins ~= v4 then
        return
    end

    warn(string.format("tutorial_gift_grant_failed %s: %s", p15.Name, if ok then "potion did not start" else tostring(result)))

    if p15.Parent and ProfileStore:GetProfile(p15) == Profile then
        t5.ArmGift(Profile)
    end
end

function t5.Server(p16) -- line: 287
    -- upvalues: Players (copy), AnalyticsService (copy), MoneyLib (copy), money (copy), t1 (copy), t3 (copy), t4 (copy), v1 (ref), t5 (copy)
    p16.MilestoneSent = {}

    v1 = function(p17, p18) -- line: 289
        -- upvalues: p16 (copy)
        local Analytics = p16.Server.Controllers.Analytics

        if Analytics and Analytics.TutorialJourney then
            Analytics:TutorialJourney(p17, p18)
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player:IsDescendantOf(Players) then
            local LogOnboardingFunnelStepEvent = AnalyticsService.LogOnboardingFunnelStepEvent

            pcall(LogOnboardingFunnelStepEvent, AnalyticsService, player, 1, "Tutorial_#6_Joined")

            if v1 then
                local v6 = v1

                pcall(v6, player, "Joined")
            end
        end
    end

    Players.PlayerAdded:Connect(function(p19) -- line: 300
        -- upvalues: Players (copy), AnalyticsService (copy), v1 (ref)
        if p19:IsDescendantOf(Players) then
            local LogOnboardingFunnelStepEvent = AnalyticsService.LogOnboardingFunnelStepEvent

            pcall(LogOnboardingFunnelStepEvent, AnalyticsService, p19, 1, "Tutorial_#6_Joined")

            if v1 then
                local v7 = v1

                pcall(v7, p19, "Joined")
            end
        end
    end)
    Players.PlayerRemoving:Connect(function(p20) -- line: 304
        -- upvalues: p16 (copy)
        p16.MilestoneSent[p20.UserId] = nil
    end)
    p16.Events.Server("Tutorial"):Connect(function(p21, p22) -- line: 308
        -- upvalues: p16 (copy), Players (copy), AnalyticsService (copy), MoneyLib (copy), money (copy), t1 (copy), t3 (copy), t4 (copy), v1 (ref), t5 (copy)
        if p22 == "OpenGift" then
            t5.OpenGift(p16, p21)
        elseif type(p22) == "string" then
            local v8 = t3[p22]

            if v8 then
                local Profile = p16.Server.ProfileStore:GetProfile(p21)

                if Profile and Profile.Data.Tutorial == v8.Step then
                    local v9 = p16.MilestoneSent[p21.UserId]

                    if not v9 then
                        v9 = {}
                        p16.MilestoneSent[p21.UserId] = v9
                    end

                    if not v9[p22] and v8.Validate(p21) then
                        v9[p22] = true

                        local Funnel, Name = v8.Funnel, v8.Name

                        if p21:IsDescendantOf(Players) then
                            local LogOnboardingFunnelStepEvent = AnalyticsService.LogOnboardingFunnelStepEvent
                            local v10 = "Tutorial_#6_" .. Name

                            pcall(LogOnboardingFunnelStepEvent, AnalyticsService, p21, Funnel, v10)

                            if v1 then
                                local v11 = v1

                                pcall(v11, p21, Name)
                            end
                        end
                    end
                end
            end
        elseif type(p22) == "number" then
            local Profile = p16.Server.ProfileStore:GetProfile(p21)

            if Profile then
                local v12 = if p22 >= 8 then 8 else p22

                if table.find(t4, v12) and Profile.Data.Tutorial < v12 then
                    local v13 = v12 == 8 and Profile.Data.Tutorial == 7

                    Profile.Data.Tutorial = v12

                    if v12 == 8 then
                        Profile.Data.Tutorial = 100
                    end

                    Profile:Replicate({
                        Tutorial = Profile.Data.Tutorial
                    })

                    if Profile.Data.Tutorial >= 100 then
                        local Quest = p16.Server.Controllers.Progression.Quest

                        if Quest then
                            Quest:EnsureAssigned(p21, Profile)
                        end
                    end

                    if v12 == 5 or v12 == 7 then
                        local v14

                        if v12 == 5 then
                            v14 = p16.Config.UpgradesConfig.GetPrice("Strength", 0)
                        else
                            local v15

                            for _, v16 in pairs(p16.Content.Item.Rod.Items or {}) do
                                local v17 = tonumber(v16.Price) or 0

                                if v17 > 0 and (v15 == nil or v17 < v15) then
                                    v15 = v17
                                end

                                v14 = v15
                            end
                        end

                        local v18 = (v14 or 0) - (Profile.Data.Cash or 0)

                        if v18 > 0 then
                            p16.Server.Controllers.Economy.Reward:Grand(p21, {
                                Type = "Currency",
                                Amount = v18
                            })
                            p16.Utils.Messaging.Notification({
                                Style = "Reward",
                                Sound = "Magic_Logo",
                                Confetti = true,
                                Player = p21,
                                Text = if v12 == 5 then string.format("Bonus %s!", money("+$" .. MoneyLib.DealWithPoints((math.floor(v18))))) else string.format("Nice haul! Bonus %s", money("+$" .. MoneyLib.DealWithPoints((math.floor(v18)))))
                            })
                        end
                    end

                    local v19 = v13 and Profile.Data.Potions.Beginner == nil

                    if v19 and t5.GiftVariant(Profile) then
                        p16.Server.Controllers.Economy.Reward:BulkGrand(p21, {
                            {
                                Type = "Bait",
                                Name = "Classic Bait",
                                Amount = 3
                            }
                        })
                        t5.ArmGift(Profile)
                    elseif v19 then
                        p16.Server.Controllers.Economy.Reward:BulkGrand(p21, {
                            {
                                Type = "Potion",
                                Name = "Coins",
                                Instant = true
                            },
                            {
                                Type = "Bait",
                                Name = "Classic Bait",
                                Amount = 3
                            }
                        })

                        local Coins = p16.Config.PotionConfig.Get("Coins")

                        if Coins then
                            task.delay(2, function() -- line: 433
                                -- upvalues: p21 (copy), Coins (copy), p16 (copy), money (copy)
                                if p21.Parent then
                                    local Notification = p16.Utils.Messaging.Notification
                                    local t7 = {
                                        Confetti = true,
                                        Player = p21
                                    }
                                    local format = string.format
                                    local v20 = Coins.DisplayName or "Coins Potion"
                                    local v21 = string.format("<font color=\"%s\">%s</font>", "#FFC800", v20)
                                    local v23 = string.format("+%d%%", (math.floor((Coins.Coins or 0) * 100 + 0.5)))

                                    t7.Text = format("%s: %s Coins for %s!", v21, string.format("<font color=\"%s\">%s</font>", "#78EB78", v23), money(string.format("%d minutes", (math.floor((Coins.Duration or 0) / 60 + 0.5)))))
                                    Notification(t7)
                                end
                            end)
                        end
                    end

                    local v26 = t1[v12]

                    if v26 then
                        local Funnel, Name = v26.Funnel, v26.Name

                        if not p21:IsDescendantOf(Players) then
                            return
                        end

                        local LogOnboardingFunnelStepEvent = AnalyticsService.LogOnboardingFunnelStepEvent
                        local v27 = "Tutorial_#6_" .. Name

                        pcall(LogOnboardingFunnelStepEvent, AnalyticsService, p21, Funnel, v27)

                        if v1 then
                            local v28 = v1

                            pcall(v28, p21, Name)
                        end
                    end
                end
            end
        end
    end)
end

return t5
