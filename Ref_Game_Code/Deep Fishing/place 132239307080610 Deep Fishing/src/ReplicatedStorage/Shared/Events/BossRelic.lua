-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local Exact = require(game:GetService("ReplicatedStorage").Shared.Modules.Time).Exact
local t1 = {}
local t2 = {}

local function isCharge(p1) -- line: 10
    if p1.SellAll == nil and p1.ThrowLuck == nil and p1.HatchLuck == nil then
        return p1.EggDrop ~= nil
    end

    return true
end

local function chargeKeys(p2, p3, p4) -- line: 14
    if p4.EggDrop then
        return {
            p3,
            p2.EggDropKey(p3),
            p2.EggDropFromKey(p3)
        }
    end

    return { p3 }
end

local function proofKey(p5, p6, p7) -- line: 21
    if not p7.SellAll and not p7.ThrowLuck and not p7.HatchLuck then
        return p5.EggDropKey(p6)
    end

    return p6
end

local function snapshot(p8, p9, p10, p11) -- line: 28
    -- upvalues: chargeKeys (copy), proofKey (copy)
    local t3 = {
        Count = 0,
        Potion = false,
        Charges = {}
    }

    if p11.SellAll ~= nil or p11.ThrowLuck ~= nil or p11.HatchLuck ~= nil or p11.EggDrop ~= nil then
        local v1 = if type(p8.Data.RelicCharges) == "table" then p8.Data.RelicCharges else {}

        for _, v2 in ipairs((chargeKeys(p9, p10, p11))) do
            t3.Charges[v2] = v1[v2] or false
        end

        t3.Count = p9.Charges(p8.Data, proofKey(p9, p10, p11))
    elseif p11.Potion then
        local Potions = p8.Data.Potions

        t3.Potion = type(Potions) == "table" and Potions[p11.Potion] or false
    end

    return t3
end

local function landed(p12, p13, p14, p15, p16) -- line: 43
    -- upvalues: proofKey (copy)
    if p15.SellAll ~= nil or p15.ThrowLuck ~= nil or p15.HatchLuck ~= nil or p15.EggDrop ~= nil then
        return p13.Charges(p12.Data, proofKey(p13, p14, p15)) > p16.Count
    end

    local Potions = p12.Data.Potions
    local v3 = type(Potions) == "table" and Potions[p15.Potion]

    if type(v3) ~= "number" then
        return false
    end

    return (tonumber(p16.Potion) or 0) < v3
end

local function grant(p17, p18, p19, p20, p21) -- line: 52
    -- upvalues: Exact (copy)
    local BossRelicConfig = p17.Config.BossRelicConfig

    if p21.SellAll ~= nil or p21.ThrowLuck ~= nil or p21.HatchLuck ~= nil or p21.EggDrop ~= nil then
        if type(p19.Data.RelicCharges) ~= "table" then
            p19.Data.RelicCharges = {}
        end

        if p21.SellAll or p21.ThrowLuck or p21.HatchLuck then
            p19.Data.RelicCharges[p20] = BossRelicConfig.Charges(p19.Data, p20) + (p21.Charges or 1)
        end

        if p21.EggDrop then
            local v4 = BossRelicConfig.EggDropKey(p20)

            p19.Data.RelicCharges[v4] = BossRelicConfig.Charges(p19.Data, v4) + 1
            p19.Data.RelicCharges[BossRelicConfig.EggDropFromKey(p20)] = Exact()
        end

        p19:Replicate({
            RelicCharges = p19.Data.RelicCharges
        })
    elseif p21.Potion then
        p17.Server.Controllers.Economy.Reward:Grand(p18, {
            Type = "Potion",
            Instant = true,
            Name = p21.Potion
        }, {
            Sku = "Boss Relic"
        })
    end
end

local function rollback(p22, p23, p24, p25, p26) -- line: 72
    p24.Data.Used = nil

    local t4 = {
        Inventory = {
            [p23] = {
                Data = {
                    Used = "__nil"
                }
            }
        }
    }

    if p25.SellAll ~= nil or p25.ThrowLuck ~= nil or p25.HatchLuck ~= nil or p25.EggDrop ~= nil then
        if type(p22.Data.RelicCharges) == "table" then
            t4.RelicCharges = {}

            for v5, v6 in pairs(p26.Charges) do
                p22.Data.RelicCharges[v5] = v6 or nil
                t4.RelicCharges[v5] = v6 or "__nil"
            end
        end
    elseif p25.Potion and type(p22.Data.Potions) == "table" then
        p22.Data.Potions[p25.Potion] = p26.Potion or nil
        t4.Potions = {
            [p25.Potion] = p26.Potion or "__nil"
        }
    end

    p22:Replicate(t4)
end

local function repaint(p27, p28, p29) -- line: 90
    local Backpack = p27.Server.Controllers.Backpack

    local function v7() -- line: 92
        -- upvalues: p28 (copy), p29 (copy), Backpack (copy)
        Backpack.Tools.RepaintRelic(Backpack, p28, p29)
    end

    local ok, result = pcall(v7)

    if not ok then
        warn(string.format("boss_relic_repaint_failed: %s %s (%s)", p28.Name, p29, (tostring(result))))
    end
end

local function fail(p30, p31) -- line: 100
    -- upvalues: t2 (copy)
    t2[p31] = os.clock() + 3
    p30.Events.Server("BossRelic"):Fire(true, p31, "Failed", 3)
end

function t1.Server(p32) -- line: 105
    -- upvalues: Players (copy), t2 (copy), snapshot (copy), landed (copy), grant (copy), rollback (copy), repaint (copy)
    Players.PlayerRemoving:Connect(function(p33) -- line: 106
        -- upvalues: t2 (copy)
        t2[p33] = nil
    end)
    p32.Events.Server("BossRelic"):Connect(function(p34, p35, p36) -- line: 110
        -- upvalues: p32 (copy), t2 (copy), snapshot (copy), landed (copy), grant (copy), rollback (copy), repaint (copy)
        if p35 == "Consume" and type(p36) == "string" and not ((t2[p34] or 0) > os.clock()) then
            local Profile = p32.Server.ProfileStore:GetProfile(p34)

            if Profile then
                local v8, v9 = p32.Services.Backpack:CanUseItem(p34, p36, {
                    ExpectedType = "Fish",
                    AllowLocked = true
                })
                local v10 = v8 and p32.Services.Backpack:RelicKey(v9)

                if v10 and not p32.Services.Backpack:IsRelicUsed(v9) then
                    local BossRelicConfig = p32.Config.BossRelicConfig
                    local v11 = BossRelicConfig.Get(v10)

                    if BossRelicConfig.HasEffect(v10) then
                        if p32.Config.PotionConfig.PausedWorlds[Profile.Data.World] then
                            p32.Utils.Messaging.Notification({
                                Style = "Error",
                                Sound = "Error",
                                Duration = 3,
                                Player = p34,
                                Text = BossRelicConfig.PAUSED_TEXT
                            })
                        elseif v11.SellAll ~= nil or v11.ThrowLuck ~= nil or v11.HatchLuck ~= nil or v11.EggDrop ~= nil or p32.Config.PotionConfig.Get(v11.Potion) then
                            if type(v9.Data) ~= "table" then
                                v9.Data = {}
                            end

                            v9.Data.Used = true
                            Profile:Replicate({
                                Inventory = {
                                    [p36] = v9
                                }
                            })

                            local v12 = snapshot(Profile, BossRelicConfig, v10, v11)
                            local ok, result = pcall(grant, p32, p34, Profile, v10, v11)

                            if ok and landed(Profile, BossRelicConfig, v10, v11, v12) then
                                p32.Events.Server("BossRelic"):Fire(true, p34, "Consumed", v11.DisplayName, BossRelicConfig.Text(v10, p32.Config.PotionConfig))
                            else
                                warn(string.format("boss_relic_grant_failed: %s %s %s (%s)", p34.Name, v10, p36, (tostring(result))))
                                rollback(Profile, p36, v9, v11, v12)
                                t2[p34] = os.clock() + 3
                                p32.Events.Server("BossRelic"):Fire(true, p34, "Failed", 3)
                            end

                            repaint(p32, p34, p36)
                        else
                            warn(string.format("boss_relic_unknown_potion: %s %s %s", p34.Name, v10, (tostring(v11.Potion))))
                            t2[p34] = os.clock() + 3
                            p32.Events.Server("BossRelic"):Fire(true, p34, "Failed", 3)
                        end
                    end
                end
            end
        end
    end)
end

return t1
