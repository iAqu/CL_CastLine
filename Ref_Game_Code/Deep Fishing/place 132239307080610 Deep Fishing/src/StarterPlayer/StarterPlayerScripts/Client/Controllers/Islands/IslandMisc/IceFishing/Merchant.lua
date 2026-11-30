-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MerchantConfig = require(ReplicatedStorage.Shared.Config.MerchantConfig)

return {
    Start = function(p1, p2) -- Start | line: 10
        -- upvalues: MerchantConfig (copy)
        p1:Stop()

        local IceFishing = MerchantConfig.AlwaysOpen.IceFishing
        local Interactable = p2:FindFirstChild("Interactable")
        local v1 = Interactable and Interactable:FindFirstChild(IceFishing.Model)
        local HumanoidRootPart = v1 and v1:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart then
            p1.ShopPrompt = p1.Modules.Interaction.Proximity.Create(function() -- line: 20
                -- upvalues: p1 (copy), IceFishing (copy)
                if p1.Mode == "Walking" then
                    p1.UI:Open("Merchant", {
                        World = "IceFishing",
                        Theme = IceFishing.Theme,
                        Title = IceFishing.Title
                    })
                end
            end, {
                Name = "IceMerchantProximity",
                MaxActivationDistance = 12,
                ActionText = "Shop",
                Parent = HumanoidRootPart,
                ObjectText = IceFishing.Title,
                HighlightParent = v1
            })
        else
            warn(string.format("ice_merchant_no_keeper: %s.Interactable.%s.HumanoidRootPart", p2.Name, IceFishing.Model))
        end
    end,
    Stop = function(p3) -- Stop | line: 34
        if p3.ShopPrompt then
            p3.ShopPrompt.Clear()
            p3.ShopPrompt = nil
        end
    end
}
