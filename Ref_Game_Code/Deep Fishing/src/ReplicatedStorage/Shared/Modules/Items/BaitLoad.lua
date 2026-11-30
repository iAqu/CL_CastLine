-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    THROWS_PER_BAIT = 5
}

function t1.Bank(p1, p2, p3, p4) -- line: 5
    -- upvalues: t1 (copy)
    local Amount = p3.Data and p3.Data.Amount or 1
    local t2 = {
        ActiveBaits = {}
    }

    if Amount <= p4 then
        p1.Data.Inventory[p2] = nil
        t2.Inventory = {
            [p2] = "__nil"
        }
    else
        p3.Data.Amount = Amount - p4
        t2.Inventory = {
            [p2] = p3
        }
    end

    if type(p1.Data.ActiveBaits) ~= "table" then
        p1.Data.ActiveBaits = {}
    end

    local Name = p3.Name

    p1.Data.ActiveBaits[Name] = (p1.Data.ActiveBaits[Name] or 0) + t1.THROWS_PER_BAIT * p4
    t2.ActiveBaits[Name] = p1.Data.ActiveBaits[Name]
    p1:Replicate(t2)
end

function t1.BestInBag(p5, p6, p7, p8) -- line: 24
    local Settings = p5.Settings
    local v1 = type(Settings) == "table"
    local v2 = if v1 then type(Settings.BaitMode) == "string" else nil
    local v3 = if not v1 or not v2 then "Auto" else Settings.BaitMode

    if v3 == "None" then
        return nil, nil
    end

    if v3 == "Auto" then
        v3 = nil
    end

    local v4, v5
    local n1 = -1

    for v6, v7 in pairs(p5.Inventory or {}) do
        if type(v7) == "table" and v7.Type == "Bait" and (not v3 or v7.Name == v3) then
            local v11 = v7.Data and v7.Data.Amount or 1
            local v12 = p7:Get(v7.Name, true)

            if v11 > 0 and v12 and not p8(v7.Name, p6) then
                local v13 = v12.Luck or 0

                if n1 < v13 or v13 == n1 and v5 and v7.Name < v5.Name then
                    n1 = v13
                    v4 = v6
                    v5 = v7
                end
            end
        end
    end

    return v4, v5
end

return t1
