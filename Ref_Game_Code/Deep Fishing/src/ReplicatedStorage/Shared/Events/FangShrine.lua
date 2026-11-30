-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {}

local function near(p1, p2, p3) -- line: 3
    local v1 = p1.Character and p1.Character:FindFirstChild("HumanoidRootPart")

    if p2 == nil or v1 == nil then
        return false
    end

    return (v1.Position - p2).Magnitude <= p3
end

local function displayPosition(p4) -- line: 8
    local FangShrineConfig = p4.Config.FangShrineConfig
    local v2 = p4.Modules.World.WorldFolder.ForKey(FangShrineConfig.World)
    local Interactable = v2 and v2:FindFirstChild("Interactable")
    local v3 = Interactable and Interactable:FindFirstChild(FangShrineConfig.Model)
    local v4 = v3 and v3:FindFirstChild("RodDisplay", true)

    return if v4 and v4:IsA("Attachment") then v4.WorldPosition else nil
end

local function buy(p5, p6, p7) -- line: 17
    -- upvalues: displayPosition (copy)
    local FangShrineConfig = p5.Config.FangShrineConfig
    local FangShrine = p5.Events.Server("FangShrine")
    local Data = p7.Data
    local Rod = FangShrineConfig.Rod

    if type(Data.Rods) == "table" then
        if Data.Rods[Rod] then
            FangShrine:Fire(true, p6, "Owned", Rod)
        else
            local WorldGateConfig = p5.Config.WorldGateConfig
            local v5 = WorldGateConfig.Get(FangShrineConfig.World)

            if not v5 or WorldGateConfig.Unlocked(Data, v5) then
                local v6 = displayPosition(p5)
                local Radius = FangShrineConfig.Radius
                local v7 = p6.Character and p6.Character:FindFirstChild("HumanoidRootPart")

                if v6 ~= nil and v7 ~= nil and (v7.Position - v6).Magnitude <= Radius then
                    local v8 = p5.Content.Item.Rod:Get(Rod, true)
                    local v9 = if v8 then type(v8.Price) == "number" else nil

                    if v8 and v9 then
                        local Price = v8.Price

                        if (Data.Cash or 0) < Price then
                            FangShrine:Fire(true, p6, "NoCash", Price)
                        else
                            Data.Cash -= Price
                            p5.Modules.Items.Enchant.Own(Data.Rods, Rod)
                            p7:Replicate({
                                Cash = Data.Cash,
                                Rods = Data.Rods
                            })
                            p5.Server.Controllers.Progression.Stats:Record(p7, {
                                CoinsSpent = Price
                            })

                            local Analytics = p5.Server.Controllers.Analytics

                            Analytics:Sink(p6, p7, Price, Analytics.Transaction.Shop, Rod)
                            Analytics:SyncRods(p6, p7)
                            p5.Server.Controllers.Economy.RodShop:Equip(p6, p7, Rod)
                            FangShrine:Fire(true, p6, "Bought", Rod)
                        end
                    end
                end
            else
                FangShrine:Fire(true, p6, "Refused", FangShrineConfig.LockedText)
            end
        end
    end
end

function t1.Server(p8) -- line: 63
    -- upvalues: buy (copy)
    local RemoteThrottle = require(game:GetService("ServerScriptService").Modules.RemoteThrottle)

    p8.Events.Server("FangShrine"):Connect(function(p9, p10) -- line: 66
        -- upvalues: p8 (copy), RemoteThrottle (copy), buy (copy)
        if p10 == "Buy" and RemoteThrottle.Allow(p9, "FangShrine", 4) then
            local Profile = p8.Server.ProfileStore:GetProfile(p9)

            if Profile then
                local v10 = p8.Config.WorldsConfig.Get(p8.Config.FangShrineConfig.World)

                if v10 and Profile.Data.World == v10.UIName then
                    buy(p8, p9, Profile)
                end
            end
        end
    end)
end

return t1
