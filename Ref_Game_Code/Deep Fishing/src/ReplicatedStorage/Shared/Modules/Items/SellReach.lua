-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Players = game:GetService("Players")
local t1 = {}
local n1 = 0
local v1 = false
local n2 = -1
local World = nil
local n3 = 0
local v2 = false

local function watch(p1) -- line: 22
    -- upvalues: n1 (ref), v1 (ref)
    if not v1 then
        v1 = true
        p1.PlayerData:OnUpdate("Inventory", function() -- line: 27
            -- upvalues: n1 (ref)
            n1 += 1
        end)
    end
end

function t1.Value(p2, p3, p4) -- line: 33
    -- upvalues: Players (copy), n1 (ref), v1 (ref), n2 (ref), World (ref), n3 (ref), v2 (ref)
    if not v1 then
        v1 = true
        p2.PlayerData:OnUpdate("Inventory", function() -- line: 27
            -- upvalues: n1 (ref)
            n1 += 1
        end)
    end

    local v3 = n2 ~= n1

    if not v3 then
        v3 = World ~= p3.World or not v2 and not (p4 <= n3)
    end

    if not v3 then
        return n3
    end

    local LocalPlayer = Players.LocalPlayer
    local n4 = 0
    local n5 = 0
    local v4 = true

    for _, v5 in pairs(p3.Inventory or {}) do
        if p2.Services.Backpack:CountsTowardCap(v5) and not p2.Modules.Items.Lock.IsLocked(v5) and p2.Config.CandyConfig.SellsHere(p2, p3, v5.Name) and not p2.Config.IceFishingConfig.IsIceFish(v5.Name) then
            local v6, v7 = p2.Config.CandyConfig.Payout(p2, p3, v5.Name, p2.Services.Item:GetSellValue(LocalPlayer, v5))

            if v6 == "Cash" then
                n4 += v7

                if p4 <= n4 then
                    n5 = n4
                    v4 = false
                    break
                end
            end
        end

        n5 = n4
    end

    n2 = n1
    World = p3.World
    n3 = n5
    v2 = v4

    return n5
end

function t1.Covers(p5, p6, p7) -- line: 67
    -- upvalues: t1 (copy)
    local v8 = p6.Cash or 0

    if p7 <= v8 then
        return false
    end

    return t1.Value(p5, p6, p7 - v8) >= p7 - v8
end

return t1
