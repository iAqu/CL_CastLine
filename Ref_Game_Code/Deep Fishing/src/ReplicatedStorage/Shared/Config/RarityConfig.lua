-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Order = {},
    Items = {
        Common = {
            Order = 1
        },
        Uncommon = {
            Order = 2
        },
        Rare = {
            Order = 3
        },
        Epic = {
            Order = 4
        },
        Legendary = {
            Order = 5
        },
        Mythic = {
            Order = 6
        },
        Secret = {
            Order = 7
        },
        Exotic = {
            Order = 8
        },
        Divine = {
            Order = 9
        },
        Exclusive = {
            Order = 10,
            OffLadder = true
        }
    }
}

for v1, v2 in t1.Items do
    if not v2.OffLadder then
        t1.Order[v2.Order] = v1
    end
end

function t1.Get(p1) -- line: 26
    -- upvalues: t1 (copy)
    return t1.Items[p1]
end

function t1.GetOrder(p2) -- line: 30
    -- upvalues: t1 (copy)
    local v3 = t1.Items[p2]

    return if v3 then v3.Order else nil
end

return t1
