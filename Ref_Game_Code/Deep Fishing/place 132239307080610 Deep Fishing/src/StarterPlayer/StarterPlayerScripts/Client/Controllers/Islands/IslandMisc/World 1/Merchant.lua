-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Time = require(game:GetService("ReplicatedStorage").Shared.Modules.Time)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MerchantConfig = require(ReplicatedStorage.Shared.Config.MerchantConfig)
local Assets = ReplicatedStorage:WaitForChild("Prefabs"):WaitForChild("Assets")

return {
    ClearPrompt = function(p1) -- ClearPrompt | line: 15
        if p1.Prompt then
            p1.Prompt.Clear()
            p1.Prompt = nil
        end
    end,
    BindPrompt = function(p2, p3) -- BindPrompt | line: 22
        -- upvalues: MerchantConfig (copy)
        p2:ClearPrompt()

        local Podium = p3:FindFirstChild("Podium")
        local Top = Podium and Podium:FindFirstChild("Top")
        local ProximityAttachment = Top and Top:FindFirstChild("ProximityAttachment")

        if ProximityAttachment then
            p2.Prompt = p2.Modules.Interaction.Proximity.Create(function() -- line: 30
                -- upvalues: p2 (copy), MerchantConfig (copy)
                p2.UI:Open("Merchant", {
                    World = MerchantConfig.World
                })
            end, {
                Name = "MerchantProximity",
                MaxActivationDistance = 10,
                ActionText = "Shop",
                ObjectText = "Traveling Merchant",
                Parent = ProximityAttachment,
                HighlightParent = p3:FindFirstChild("NPC")
            })
        end
    end,
    Place = function(p4, p5) -- Place | line: 42
        -- upvalues: Assets (copy)
        p4.Wagon = p4.Wagon or Assets:FindFirstChild("World_1_Island_Merchant")

        local Wagon = p4.Wagon

        if Wagon then
            if p5 and p4.Spot ~= nil then
                Wagon.Parent = p4.Spot
                p4:BindPrompt(Wagon)
            else
                Wagon.Parent = Assets
                p4:ClearPrompt()
            end
        end
    end,
    Refresh = function(p6) -- Refresh | line: 57
        -- upvalues: Time (copy), MerchantConfig (copy)
        local v1 = Time.Now()
        local v2, v3 = MerchantConfig.Status(v1)

        if p6.Title then
            p6.Title.Text = v2
        end

        if p6.Arrival then
            p6.Arrival.Text = v3
        end

        local Present = MerchantConfig.Window(v1).Present

        if Present ~= p6.Present then
            p6.Present = Present
            p6:Place(Present)
        end
    end,
    Start = function(p7, p8) -- Start | line: 74
        p7:Stop()

        local v4 = p8:FindFirstChild("Merchant Island")

        p7.Spot = v4 and v4:FindFirstChild("MerchantSpot")

        local Status = v4 and v4:FindFirstChild("Status")
        local v5 = Status and Status:FindFirstChild("Billboard", true)

        p7.Title = v5 and v5:FindFirstChild("Title")
        p7.Arrival = v5 and v5:FindFirstChild("Arrival")
        p7:Refresh()
        p7.PollThread = task.spawn(function() -- line: 85
            -- upvalues: p7 (copy)
            while true do
                task.wait(1)
                p7:Refresh()
            end
        end)
    end,
    Stop = function(p9) -- Stop | line: 93
        if p9.PollThread then
            task.cancel(p9.PollThread)
            p9.PollThread = nil
        end

        p9:Place(false)
        p9.Present = nil
        p9.Spot = nil
        p9.Title = nil
        p9.Arrival = nil
    end
}
