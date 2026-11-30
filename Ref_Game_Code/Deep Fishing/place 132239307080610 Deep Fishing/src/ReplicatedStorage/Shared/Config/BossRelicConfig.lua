-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Relics = {
        Kraken = {
            DisplayName = "Kraken's Payday",
            Button = "Potion_Kraken",
            SellAll = 10
        },
        SunkenKing = {
            DisplayName = "Crown of the Deep",
            Button = "Potion_SunkenKing",
            ThrowLuck = 50
        },
        SunkenQueen = {
            DisplayName = "Pearl of the Tide Queen",
            Button = "Potion_SunkenQueen",
            ThrowLuck = 100,
            Charges = 3
        },
        Whale = {
            DisplayName = "Whale's Blossom Song",
            Button = "Potion_Whale",
            EggDrop = 3,
            HatchLuck = 5
        },
        JackOLure = {
            DisplayName = "Jack's Haunted Lantern",
            Button = "Potion_JackOLure",
            Potion = "GhostLight"
        },
        Wraithwhale = {
            DisplayName = "Wraithwhale's Requiem",
            Button = "Potion_Wraithwhale",
            Potion = "CathedralLight"
        },
        GlacierTyrant = {
            DisplayName = "Tyrant's Ice Fang",
            Button = "Potion_GlacierTyrant",
            ThrowLuck = 60
        },
        AuroraElder = {
            DisplayName = "Elder's Northern Light",
            Button = "Potion_AuroraElder",
            ThrowLuck = 120,
            Charges = 3
        },
        RiptideSovereign = {
            DisplayName = "Riptide",
            Button = "Potion_RiptideSovereign",
            ThrowLuck = 150,
            ThrowDistance = 1.25,
            Charges = 5
        }
    }
}

function t1.Get(p1) -- line: 56
    -- upvalues: t1 (copy)
    return if type(p1) == "string" then t1.Relics[p1] else nil
end

t1.USED_TAG = "[Used]"
t1.USED_TEXT = "Already used"
t1.SEALED_TEXT = "Still sealed. Coming soon!"
t1.PAUSED_TEXT = "Bosses don't work here"

function t1.HasEffect(p2) -- line: 68
    -- upvalues: t1 (copy)
    local v1 = t1.Get(p2)

    if v1 == nil then
        return false
    end

    if v1.SellAll == nil and v1.ThrowLuck == nil and v1.HatchLuck == nil and v1.EggDrop == nil then
        return v1.Potion ~= nil
    end

    return true
end

function t1.UsedName(p3) -- line: 74
    -- upvalues: t1 (copy)
    return string.format("%s %s", p3, t1.USED_TAG)
end

local function upcoming(p4, p5) -- line: 81
    local v2 = p4.Charges or 1

    if v2 > 1 then
        return string.format("next %d <font color=\"%s\">%ss</font>", v2, "#FF5C5C", p5)
    end

    return string.format("next <font color=\"%s\">%s</font>", "#FF5C5C", p5)
end

function t1.Text(p6, p7) -- line: 89
    -- upvalues: t1 (copy), upcoming (copy)
    local v3 = t1.Get(p6)

    if not v3 then
        return ""
    end

    if not t1.HasEffect(p6) then
        return t1.SEALED_TEXT
    end

    if v3.SellAll then
        return string.format("<font color=\"%s\">x%s</font> Cash on your %s", "#5CFF6B", tostring(v3.SellAll), upcoming(v3, "Sell All"))
    end

    if v3.ThrowLuck then
        local v4 = string.format("<font color=\"%s\">x%s</font> Luck on your %s", "#5CFF6B", tostring(v3.ThrowLuck), upcoming(v3, "Throw"))

        if v3.ThrowDistance then
            v4 = string.format("%s, thrown <font color=\"%s\">%d%%</font> further", v4, "#5CFF6B", (math.round((v3.ThrowDistance - 1) * 100)))
        end

        return v4
    end

    if not (v3.EggDrop or v3.HatchLuck) then
        local v6 = v3.Potion and p7 and p7.Get(v3.Potion)

        if not v6 then
            return v3.DisplayName or ""
        end

        local t2 = {}

        if type(v6.Coins) == "number" then
            table.insert(t2, string.format("x%s Cash", (tostring(1 + v6.Coins))))
        end

        if type(v6.Luck) == "number" then
            table.insert(t2, string.format("+%d%% Luck", (math.round(v6.Luck * 100))))
        end

        if type(v6.Rarity) == "table" then
            local t3 = {}
            local v11

            for v12, v13 in pairs(v6.Rarity) do
                table.insert(t3, v12)
                v11 = math.max(v11 or v13, v13)
            end

            table.sort(t3, function(p8, p9) -- line: 137
                return p9 < p8
            end)

            if v11 then
                table.insert(t2, string.format("<font color=\"%s\">x%s</font> <font color=\"%s\">%s</font> odds", "#5CFF6B", tostring(v11), "#FF5C5C", table.concat(t3, " &amp; ")))
            end
        end

        return string.format("%s for %d min", table.concat(t2, " & "), (math.round(v6.Duration / 60)))
    end

    local t4 = {}

    if v3.EggDrop then
        table.insert(t4, string.format("<font color=\"%s\">x%s</font> Egg odds in your next <font color=\"%s\">Egg Drop</font>", "#5CFF6B", tostring(v3.EggDrop), "#FF5C5C"))
    end

    if v3.HatchLuck then
        table.insert(t4, string.format("<font color=\"%s\">x%s</font> Luck on your next <font color=\"%s\">Hatch</font>", "#5CFF6B", tostring(v3.HatchLuck), "#FF5C5C"))
    end

    return table.concat(t4, " + ")
end

function t1.Charges(p10, p11) -- line: 150
    local v20 = p10 and p10.RelicCharges
    local v21 = type(v20) == "table" and v20[p11]

    if type(v21) ~= "number" then
        return 0
    end

    return (math.max(math.floor(v21), 0))
end

function t1.SellAllBoost(p12) -- line: 156
    -- upvalues: t1 (copy)
    local n1 = 1
    local v23

    for v24, v25 in pairs(t1.Relics) do
        if v25.SellAll and n1 < v25.SellAll and t1.Charges(p12, v24) > 0 then
            v23 = v24
            n1 = v25.SellAll
        end
    end

    return n1, v23
end

function t1.ThrowLuckBoost(p13) -- line: 166
    -- upvalues: t1 (copy)
    local n2 = 1
    local v26

    for v27, v28 in pairs(t1.Relics) do
        if v28.ThrowLuck and n2 < v28.ThrowLuck and t1.Charges(p13, v27) > 0 then
            v26 = v27
            n2 = v28.ThrowLuck
        end
    end

    return n2, v26
end

function t1.ThrowDistance(p14) -- line: 176
    -- upvalues: t1 (copy)
    local v29 = t1.Get(p14)

    return v29 and v29.ThrowDistance or 1
end

function t1.HatchLuckBoost(p15) -- line: 181
    -- upvalues: t1 (copy)
    local n3 = 1
    local v30

    for v31, v32 in pairs(t1.Relics) do
        if v32.HatchLuck and n3 < v32.HatchLuck and t1.Charges(p15, v31) > 0 then
            v30 = v31
            n3 = v32.HatchLuck
        end
    end

    return n3, v30
end

function t1.EggDropKey(p16) -- line: 191
    return p16 .. "EggDrop"
end

function t1.EggDropUntilKey(p17) -- line: 195
    return p17 .. "EggDropUntil"
end

function t1.EggDropFromKey(p18) -- line: 199
    return p18 .. "EggDropFrom"
end

function t1.EggDropActive(p19, p20, p21) -- line: 203
    -- upvalues: t1 (copy)
    local v33 = p19 and p19.RelicCharges
    local v34 = type(v33) == "table" and tonumber(v33[t1.EggDropUntilKey(p20)])

    return if v34 and p21 < v34 then v34 else nil
end

function t1.EggDropBoost(p22, p23, p24, p25) -- line: 209
    -- upvalues: t1 (copy)
    local v36 = p22 and p22.RelicCharges

    if type(v36) ~= "table" then
        return 1, false
    end

    local n4 = 1

    for v37, v38 in pairs(t1.Relics) do
        if v38.EggDrop and n4 < v38.EggDrop and t1.EggDropActive(p22, v37, p23) then
            n4 = v38.EggDrop
        end
    end

    if n4 > 1 or not p24 then
        return n4, false
    end

    local v39

    for v40, v41 in pairs(t1.Relics) do
        local v43 = tonumber(v36[t1.EggDropFromKey(v40)])
        local v44 = v43 == nil or p25 ~= nil and v43 <= p25

        if v41.EggDrop and n4 < v41.EggDrop and v44 and t1.Charges(p22, t1.EggDropKey(v40)) > 0 then
            v39 = v40
            n4 = v41.EggDrop
        end
    end

    if not v39 then
        return 1, false
    end

    local v45 = t1.EggDropKey(v39)

    v36[v45] = t1.Charges(p22, v45) - 1
    v36[t1.EggDropUntilKey(v39)] = p24

    return n4, true
end

return t1
