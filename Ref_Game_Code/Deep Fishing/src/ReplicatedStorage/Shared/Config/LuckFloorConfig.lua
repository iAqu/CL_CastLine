-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Enabled = true,
    TUTORIAL_EPIC_STEP = 6,
    LEGENDARY_BY_CAST = 12
}

t1.Schedule = {
    {
        Id = "TutorialEpic",
        Rarity = "Epic",
        World = 1,
        Step = t1.TUTORIAL_EPIC_STEP
    },
    {
        Id = "FirstEpic",
        Rarity = "Epic",
        World = 1,
        ByCast = 3
    },
    {
        Id = "FirstLegendary",
        Rarity = "Legendary",
        World = 1,
        ByCast = t1.LEGENDARY_BY_CAST
    },
    {
        Id = "LegendaryBridge",
        Rarity = "Legendary",
        World = 1,
        Gap = 20,
        Max = 2
    }
}

function t1.StepEntry(p1) -- line: 15
    -- upvalues: t1 (copy)
    return p1 == t1.TUTORIAL_EPIC_STEP
end

t1.DeepHint = "<font color='%s'>%s</font> fish swim deeper! Upgrade Strength and Weight"

local t2 = {}

for _, v1 in ipairs(t1.Schedule) do
    if v1.Gap then
        t2[v1.Rarity] = true
    end
end

function t1.State(p2) -- line: 28
    local LuckFloor = p2.LuckFloor

    if type(LuckFloor) ~= "table" then
        LuckFloor = {}
        p2.LuckFloor = LuckFloor
    end

    LuckFloor.Casts = tonumber(LuckFloor.Casts) or 0

    for _, v2 in ipairs({ "Since", "Delivered", "Pending", "Hinted" }) do
        if type(LuckFloor[v2]) ~= "table" then
            LuckFloor[v2] = {}
        end
    end

    return LuckFloor
end

function t1.CountCast(p3, p4) -- line: 43
    -- upvalues: t2 (copy)
    p3.Casts += 1

    for v4 in pairs(t2) do
        if (p4[v4] or 0) > 0 then
            p3.Since[v4] = (p3.Since[v4] or 0) + 1
        end
    end
end

function t1.Due(p5, p6, p7, p8) -- line: 52
    -- upvalues: t1 (copy)
    for _, v5 in ipairs(t1.Schedule) do
        if not v5.World or v5.World == p7 then
            local v7 = p6[v5.Rarity] or 0

            if v5.Step or p8 then
                if v5.Step and v5.Step == p8 and v7 == 0 then
                    return v5
                end
            elseif v5.ByCast and v7 == 0 and p5.Casts >= v5.ByCast or v5.Gap and v7 > 0 and (p5.Delivered[v5.Id] or 0) < v5.Max and (p5.Since[v5.Rarity] or 0) >= v5.Gap then
                return v5
            end
        end
    end

    return nil
end

local t3 = {}

function t1.Species(p9, p10, p11) -- line: 76
    -- upvalues: t3 (copy)
    local v8 = p10 .. "|" .. tostring(p11)
    local v9 = t3[v8]

    if v9 ~= nil then
        return v9 or nil
    end

    local n1 = 1e999
    local v10

    for v11, v12 in pairs(p9) do
        if v12.Rarity == p10 and v12.World == p11 and not (v12.NoRoll or v12.Night) and (v12.RollOdds or 0) > 0 then
            local v13 = v12.SellPrice or 0

            if v13 < n1 or v13 == n1 and v10 and v11 < v10 then
                n1 = v13
                v10 = v11
            end
        end
    end

    t3[v8] = v10 or false

    return v10
end

function t1.Settle(p12, p13) -- line: 96
    -- upvalues: t2 (copy)
    local t4 = {}

    for v14, v15 in pairs(p13) do
        if not (v15 <= 0) then
            if t2[v14] then
                p12.Since[v14] = 0
            end

            local v16 = p12.Pending[v14]

            if type(v16) == "table" then
                p12.Pending[v14] = nil
                p12.Delivered[v16.Id] = (p12.Delivered[v16.Id] or 0) + 1

                local v17 = v16.Deep == true and not p12.Hinted[v14]

                if v17 then
                    p12.Hinted[v14] = true
                end

                table.insert(t4, {
                    Id = v16.Id,
                    Rarity = v14,
                    Deep = v16.Deep == true,
                    Hint = v17
                })
            end
        end
    end

    return t4
end

return t1
