-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lock = require(ReplicatedStorage.Shared.Modules.Items.Lock)
local t1 = {}

local function stackKey(p1, p2) -- line: 15
    return p1 .. "/" .. p2
end

local function stackAmount(p3) -- line: 19
    if type(p3.Data) ~= "table" then
        return 1
    end

    return tonumber(p3.Data.Amount) or 1
end

function t1.UsableFish(p4, p5, p6, p7, p8) -- line: 24
    -- upvalues: Lock (copy)
    if type(p8) ~= "table" or p8.Type ~= "Fish" then
        return false
    end

    if type(p8.Name) == "string" then
        if Lock.IsLocked(p8) then
            return false
        end

        local v1 = type(p6.EquippedFish) == "table"
        local v2 = if v1 then type(p6.EquippedFish[p7]) == "number" else nil

        if v1 and v2 or p4.Services.Backpack:RelicKey(p8) then
            return false
        end

        return not p4.Services.Backpack:HasHideTag(p5, p8, p6.Inventory)
    end

    return false
end

function t1.Pool(p9, p10, p11) -- line: 40
    -- upvalues: Lock (copy), t1 (copy)
    local t2 = {
        Fish = {},
        Stacks = {}
    }
    local v4 = type(p11) == "table"
    local v5 = if v4 then type(p11.Inventory) == "table" else nil

    if v4 and v5 then
        for v6, v7 in pairs(p11.Inventory) do
            if type(v7) == "table" and type(v7.Name) == "string" then
                if v7.Type == "Fish" then
                    if t1.UsableFish(p9, p10, p11, v6, v7) then
                        local RarityName = p9.Services.Item:GetRarityName(v7)

                        t2.Fish[RarityName] = t2.Fish[RarityName] or {}
                        table.insert(t2.Fish[RarityName], {
                            GUID = v6,
                            Item = v7
                        })
                    end
                elseif type(v7.Type) == "string" and not Lock.IsLocked(v7) then
                    local v9 = v7.Type .. "/" .. v7.Name

                    t2.Stacks[v9] = t2.Stacks[v9] or {}
                    table.insert(t2.Stacks[v9], {
                        GUID = v6,
                        Amount = type(v7.Data) == "table" and tonumber(v7.Data.Amount) or 1
                    })
                end
            end
        end
    end

    return t2
end

function t1.Have(p12, p13) -- line: 65
    if p13.Fish then
        return #(p12.Fish[p13.Fish] or {})
    end

    local n1 = 0

    for _, v11 in ipairs(p12.Stacks[p13.Type .. "/" .. p13.Item] or {}) do
        n1 += v11.Amount
    end

    return n1
end

function t1.Owned(p14, p15) -- line: 78
    if p15.Output.Type ~= "Key" or type(p14) ~= "table" then
        return false
    end

    local Name = p15.Output.Name

    if type(p14.FoundKeys) == "table" and p14.FoundKeys[Name] == true then
        return true
    end

    for _, v12 in pairs(p14.Inventory or {}) do
        if type(v12) == "table" and v12.Type == "Key" and v12.Name == Name then
            return true
        end
    end

    return false
end

function t1.MaxCrafts(p16, p17, p18, p19) -- line: 94
    -- upvalues: t1 (copy)
    if t1.Owned(p17, p18) then
        return 0
    end

    local v13 = if p18.Output.Type == "Key" then 1 else p19

    for _, v14 in ipairs(p18.Inputs) do
        v13 = math.min(v13, (math.floor(t1.Have(p16, v14) / v14.Amount)))
    end

    return (math.max(v13, 0))
end

function t1.Pick(p20, p21, p22, p23, p24) -- line: 107
    local t5 = {
        Fish = {},
        Stacks = {}
    }

    for _, v17 in ipairs(p23.Inputs) do
        local v18 = v17.Amount * p24

        if v17.Fish then
            local v19 = p22.Fish[v17.Fish] or {}

            if #v19 < v18 then
                return nil
            end

            for _, v20 in ipairs(v19) do
                v20.Value = v20.Value or p20.Services.Item:GetSellValue(p21, v20.Item) or 0
            end

            table.sort(v19, function(p25, p26) -- line: 119
                if p25.Value == p26.Value then
                    return p25.GUID < p26.GUID
                end

                return p25.Value < p26.Value
            end)

            for i = 1, v18 do
                table.insert(t5.Fish, v19[i].GUID)
            end
        else
            for _, v21 in ipairs(p22.Stacks[v17.Type .. "/" .. v17.Item] or {}) do
                if v18 <= 0 then
                    break
                end

                local v22 = math.min(v21.Amount, v18)

                t5.Stacks[v21.GUID] = (t5.Stacks[v21.GUID] or 0) + v22
                v18 -= v22
            end

            if v18 > 0 then
                return nil
            end
        end
    end

    return t5
end

return t1
