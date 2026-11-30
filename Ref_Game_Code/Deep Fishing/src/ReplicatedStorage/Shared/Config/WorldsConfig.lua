-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Worlds = {
        ["World 1"] = {
            UIName = "World 1",
            DisplayName = "Fernshore",
            RequiredLevel = 1,
            WorldNumber = 1,
            UpgradeEffect = 1,
            DepthScale = 1
        },
        ["World 2"] = {
            UIName = "The Desert",
            DisplayName = "Dunehaven",
            RequiredLevel = 15,
            UnlockPrice = 8E+06,
            WorldNumber = 2,
            UpgradeEffect = 1,
            DepthScale = 1.1
        },
        ["World 3"] = {
            UIName = "The Tundra",
            DisplayName = "Frostmere",
            RequiredLevel = 40,
            UnlockPrice = 4.5E+09,
            WorldNumber = 3,
            UpgradeEffect = 1,
            DepthScale = 1.2
        },
        ["World 4"] = {
            UIName = "The Volcano",
            DisplayName = "Emberdeep",
            RequiredLevel = 65,
            UnlockPrice = 4E+11,
            WorldNumber = 4,
            UpgradeEffect = 1,
            DepthScale = 1.25
        },
        ["World 5"] = {
            UIName = "The Jungle",
            DisplayName = "Verdant Crown",
            RequiredLevel = 105,
            UnlockPrice = 3E+12,
            WorldNumber = 7,
            Rank = 5,
            UpgradeEffect = 1,
            DepthScale = 1.25
        },
        Halloween = {
            UIName = "Halloween 2026",
            DisplayName = "Haunted Hollow",
            RequiredLevel = 8,
            WorldNumber = 6,
            UpgradeEffect = 1,
            DepthScale = 0.8,
            Event = true,
            Closed = true,
            Shelf = "Events",
            Currency = "CandyCorn",
            AlwaysNight = true,
            NightOutdoorAmbient = Color3.fromRGB(126, 136, 205)
        },
        Pond = {
            UIName = "Pond",
            DisplayName = "Pond",
            RequiredLevel = 5,
            UnlockPrice = 25000,
            WorldNumber = 0,
            UpgradeEffect = 1,
            DepthScale = 1,
            NoFishing = true
        },
        IceFishing = {
            UIName = "IceFishing",
            DisplayName = "Ice Fishing",
            RequiredLevel = 10,
            WorldNumber = 0,
            UpgradeEffect = 1,
            DepthScale = 1,
            NoFishing = true,
            JoinBestWorld = true,
            Shelf = "Events"
        },
        World_2_Maze = {
            UIName = "World_2_Maze",
            DisplayName = "Sun Temple Maze",
            RequiredLevel = 10,
            WorldNumber = 0,
            UpgradeEffect = 1,
            DepthScale = 1,
            NoFishing = true,
            SubWorldOf = "World 2",
            CanEnter = function(p1) -- CanEnter | line: 93
                if type(p1.Maze) == "table" then
                    return p1.Maze.KeyInserted == true
                end

                return false
            end
        },
        World_3_Cave = {
            UIName = "World_3_Cave",
            DisplayName = "Frozen Cave",
            RequiredLevel = 25,
            WorldNumber = 0,
            UpgradeEffect = 1,
            DepthScale = 1,
            NoFishing = true,
            SubWorldOf = "World 3",
            CanEnter = function(p2) -- CanEnter | line: 106
                if type(p2.Cave) == "table" then
                    return p2.Cave.KeyInserted == true
                end

                return false
            end
        },
        World_4_Volcano = {
            UIName = "World_4_Volcano",
            DisplayName = "Ember Volcano",
            RequiredLevel = 65,
            WorldNumber = 0,
            UpgradeEffect = 1,
            DepthScale = 1,
            NoFishing = true,
            SubWorldOf = "World 4",
            CanEnter = function(p3) -- CanEnter | line: 119
                if type(p3.Volcano) == "table" then
                    return p3.Volcano.KeyInserted == true
                end

                return false
            end
        },
        World_5_Jungle = {
            UIName = "World_5_Jungle",
            DisplayName = "Verdant Jungle",
            RequiredLevel = 105,
            WorldNumber = 0,
            UpgradeEffect = 1,
            DepthScale = 1,
            NoFishing = true,
            SubWorldOf = "World 5",
            CanEnter = function(p4) -- CanEnter | line: 132
                if type(p4.Jungle) == "table" then
                    return p4.Jungle.KeyInserted == true
                end

                return false
            end
        }
    },
    RodStep = 0.45
}

local function isEventNumber(p5) -- line: 140
    -- upvalues: t1 (copy)
    for _, v1 in pairs(t1.Worlds) do
        if v1.Event and v1.WorldNumber == p5 then
            return true
        end
    end

    return false
end

local function rankOf(p6) -- line: 149
    -- upvalues: t1 (copy)
    for _, v2 in pairs(t1.Worlds) do
        if v2.WorldNumber == p6 and v2.Rank then
            return v2.Rank
        end
    end

    return p6 or 1
end

function t1.RodFactor(p7, p8) -- line: 158
    -- upvalues: t1 (copy)
    local v3 = false
    local v4

    for _, v5 in pairs(t1.Worlds) do
        if v5.Event and v5.WorldNumber == p8 then
            v4 = true
            v3 = true
            break
        end
    end

    if not v3 then
        v4 = false
    end

    if v4 then
        return 1
    end

    local v6 = false
    local v7

    for _, v8 in pairs(t1.Worlds) do
        if v8.WorldNumber == p8 and v8.Rank then
            v7 = v8.Rank
            v6 = true
            break
        end
    end

    if not v6 then
        v7 = p8 or 1
    end

    local v9 = false
    local v10

    for _, v11 in pairs(t1.Worlds) do
        if v11.WorldNumber == p7 and v11.Rank then
            v10 = v11.Rank
            v9 = true
            break
        end
    end

    if not v9 then
        v10 = p7 or 1
    end

    local v12 = v7 - v10

    if v12 <= 0 then
        return 1
    end

    return t1.RodStep ^ v12
end

function t1.HomeOf(p9) -- line: 169
    -- upvalues: t1 (copy)
    local v13 = p9 and t1.Worlds[p9]

    return v13 and v13.WorldNumber or 1
end

function t1.Get(p10) -- line: 174
    -- upvalues: t1 (copy)
    return t1.Worlds[p10]
end

function t1.KeyFromUIName(p11) -- line: 178
    -- upvalues: t1 (copy)
    for v14, v15 in pairs(t1.Worlds) do
        if v14 == p11 or v15.UIName == p11 then
            return v14
        end
    end

    return nil
end

function t1.ParentOf(p12) -- line: 187
    -- upvalues: t1 (copy)
    local v16 = p12 and t1.KeyFromUIName(p12)
    local v17 = v16 and t1.Worlds[v16]

    return v17 and v17.SubWorldOf
end

function t1.DisplayNameOf(p13) -- line: 193
    -- upvalues: t1 (copy)
    local v18 = p13 and t1.KeyFromUIName(p13)
    local v19 = v18 and t1.Worlds[v18]
    local v20 = not v19 and p13 and tonumber(string.match(p13, "^World%s*(%d+)$"))

    if v20 then
        for _, v21 in pairs(t1.Worlds) do
            if v21.WorldNumber == v20 and not v21.NoFishing then
                v19 = v21
                break
            end
        end
    end

    return v19 and (v19.DisplayName or v19.UIName)
end

function t1.ForPlayerData(p14) -- line: 208
    -- upvalues: t1 (copy)
    local v22 = p14 and t1.KeyFromUIName(p14.World or "")

    return t1.Worlds[v22 or "World 1"]
end

function t1.BestFishingWorld(p15) -- line: 213
    -- upvalues: t1 (copy)
    local v23 = t1.Worlds["World 1"]
    local UnlockedWorlds = p15 and p15.UnlockedWorlds or {}
    local v24 = p15 and t1.KeyFromUIName(p15.World or "")

    for v25, v26 in pairs(t1.Worlds) do
        if not (v26.NoFishing or v26.Event) and (UnlockedWorlds[v25] or v25 == v24) and (v26.WorldNumber or 0) > (v23.WorldNumber or 0) then
            v23 = v26
        end
    end

    return v23
end

function t1.ThrowRecordKey(p16) -- line: 229
    -- upvalues: t1 (copy)
    local v27 = p16 and t1.KeyFromUIName(p16.World or "")

    if v27 then
        return t1.ParentOf(v27) or v27
    end

    return "World 1"
end

function t1.ThrowWorlds() -- line: 234
    -- upvalues: t1 (copy)
    local t2 = {}

    for v28, v29 in pairs(t1.Worlds) do
        if not v29.NoFishing and not v29.SubWorldOf then
            table.insert(t2, v28)
        end
    end

    table.sort(t2, function(p17, p18) -- line: 241
        -- upvalues: t1 (copy)
        local v30 = t1.Worlds[p17].WorldNumber or 0
        local v31 = t1.Worlds[p18].WorldNumber or 0

        if v30 < v31 then
            return true
        end

        if v30 == v31 then
            return p17 < p18
        end

        return false
    end)

    return t2
end

local function throwsBy(p19, p20) -- line: 248
    local v32 = p19 and p19.Stats
    local v33 = type(v32) == "table" and v32[p20]

    return if type(v33) == "table" then v33 else nil
end

function t1.ThrowRecord(p21, p22) -- line: 254
    -- upvalues: t1 (copy)
    local v34 = p21 and p21.Stats
    local v35 = type(v34) == "table" and v34.LongestThrowByWorld

    if type(v35) ~= "table" then
        v35 = nil
    end

    local v36, v37

    if v35 then
        local v38 = v35[p22 or t1.ThrowRecordKey(p21)]

        if v38 then
            v36 = v38
            v37 = true
        else
            v37 = false
        end
    else
        v37 = false
    end

    if not v37 then
        v36 = 0
    end

    return v36
end

function t1.RankedThrow(p23, p24) -- line: 259
    -- upvalues: t1 (copy)
    local v39 = p23 and p23.Stats
    local v40 = type(v39) == "table" and v39.RankedThrowByWorld

    if type(v40) ~= "table" then
        v40 = nil
    end

    local v41, v42

    if v40 then
        local v43 = v40[p24 or t1.ThrowRecordKey(p23)]

        if v43 then
            v41 = v43
            v42 = true
        else
            v42 = false
        end
    else
        v42 = false
    end

    if not v42 then
        v41 = 0
    end

    return v41
end

function t1.SeedThrowRecords(p25) -- line: 264
    -- upvalues: t1 (copy)
    local v44 = p25 and p25.Stats

    if type(v44) ~= "table" or v44.ThrowRecordsSeeded then
        return false
    else
        v44.ThrowRecordsSeeded = true

        if type(v44.LongestThrowByWorld) ~= "table" then
            v44.LongestThrowByWorld = {}
        end
    end

    local v46 = v44.LongestThrow or 0

    if not (v46 <= 0) then
        local LongestThrowByWorld = v44.LongestThrowByWorld
        local v47 = p25.UnlockedWorlds or {}
        local v48 = t1.ThrowRecordKey(p25)

        for v49, v50 in pairs(t1.Worlds) do
            if not v50.NoFishing and not v50.Event and not v50.SubWorldOf and LongestThrowByWorld[v49] == nil and (v49 == "World 1" or v49 == v48 or v47[v49]) then
                LongestThrowByWorld[v49] = v46
            end
        end
    end

    return true
end

require(script.Parent.BalancePass).Apply("Worlds", t1.Worlds)

return t1
