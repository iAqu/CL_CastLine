-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Window = 180,
    JoinGrace = 60,
    TravelHold = 12,
    CutsceneHold = 120,
    CutsceneBudget = 240,
    CutsceneBudgetWindow = 600,
    MenuHold = 300,
    MenuBudget = 600,
    MenuBudgetWindow = 900,
    Milestones = {
        {
            At = 50,
            Luck = 0.05
        },
        {
            At = 150,
            Luck = 0.05,
            XP = 0.05
        },
        {
            At = 250,
            Luck = 0.1,
            XP = 0.05
        },
        {
            At = 500,
            Luck = 0.1,
            XP = 0.1
        },
        {
            At = 1000,
            Luck = 0.15,
            XP = 0.1
        },
        {
            At = 2500,
            Luck = 0.2,
            XP = 0.15
        }
    },
    BoostOrder = { "Luck", "XP" },
    BoostColors = {
        Luck = Color3.fromHex("5EEA4A"),
        XP = Color3.fromHex("52F9F9")
    }
}

function t1.Milestone(p1) -- line: 34
    -- upvalues: t1 (copy)
    local v1

    for _, v2 in ipairs(t1.Milestones) do
        if p1 < v2.At then
            break
        end

        v1 = v2
    end

    return v1
end

function t1.Multiplier(p2, p3) -- line: 45
    -- upvalues: t1 (copy)
    local v3 = t1.Milestone(p2)

    return 1 + (v3 and v3[p3] or 0)
end

function t1.Lines(p4) -- line: 50
    -- upvalues: t1 (copy)
    local v4 = t1.Milestone(p4)
    local t2 = {}

    if v4 then
        for _, v5 in ipairs(t1.BoostOrder) do
            local v6 = v4[v5]

            if v6 and not (v6 <= 0) then
                table.insert(t2, {
                    Key = v5,
                    Text = string.format("+%d%% %s", math.round(v6 * 100), v5),
                    Color = t1.BoostColors[v5]
                })
            end
        end
    end

    return t2
end

return t1
