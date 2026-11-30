-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Digits = 4,
    World = "World 1",
    Title = "Codebreaker",
    Reward = {
        Potions = {
            {
                Name = "Luck",
                Amount = 2
            }
        },
        Baits = {
            {
                Name = "Tide Bait",
                Amount = 5
            }
        }
    }
}

function t1.IsValid(p1) -- line: 30
    -- upvalues: t1 (copy)
    if type(p1) == "string" and #p1 == t1.Digits then
        return string.match(p1, "^%d+$") ~= nil
    end

    return false
end

function t1.Generate() -- line: 34
    -- upvalues: t1 (copy)
    local v1 = table.create(t1.Digits, "")
    local v2 = Random.new()

    for i = 1, t1.Digits do
        v1[i] = tostring(v2:NextInteger(0, 9))
    end

    return table.concat(v1)
end

function t1.Hint(p2, p3) -- line: 44
    -- upvalues: t1 (copy)
    local _ = table.create(t1.Digits, "_")

    if t1.IsValid(p2) then
        _[p3] = string.sub(p2, p3, p3)
    else
        _[p3] = "?"
    end

    return table.concat(_, " ")
end

return t1
