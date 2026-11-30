-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    NPC = "Headless Horseman",
    Boat = "Hollow Grin",
    Active = false,
    Pieces = {
        "Pumpkin Head",
        "Bat Sail",
        "Horse Figurehead",
        "Ship Wheel",
        "Throne Seat",
        "Flag",
        "Anchor",
        "Spiked Rail",
        "Hull Plank",
        "Lantern"
    },
    Placed = {
        ["Throne Seat"] = "World 1",
        ["Spiked Rail"] = "World 1",
        ["Bat Sail"] = "World 2",
        ["Hull Plank"] = "World 2",
        ["Ship Wheel"] = "Halloween",
        Lantern = "Halloween",
        Flag = "Halloween"
    },
    MarkerFolder = "HorsemanPieces",
    PickupRange = 30,
    Fished = { "Pumpkin Head", "Horse Figurehead", "Anchor" },
    FishWorld = "Halloween",
    FishOneIn = 40,
    FishFloor = 60,
    Progress = function(p1) -- Progress | line: 57
        local v1 = p1 and p1.HorsemanQuest

        if type(v1) == "table" then
            return v1
        end

        return {
            Started = false,
            Claimed = false,
            Pieces = {},
            Given = {}
        }
    end
}

local function has(p2, p3) -- line: 65
    if type(p2) == "table" then
        return p2[p3] == true
    end

    return false
end

function t1.IsGiven(p4, p5) -- line: 69
    -- upvalues: t1 (copy)
    local Given = t1.Progress(p4).Given

    if type(Given) == "table" then
        return Given[p5] == true
    end

    return false
end

function t1.Given(p6) -- line: 74
    -- upvalues: t1 (copy)
    local n1 = 0

    for _, v2 in ipairs(t1.Pieces) do
        if t1.IsGiven(p6, v2) then
            n1 += 1
        end
    end

    return n1
end

function t1.Held(p7) -- line: 85
    -- upvalues: t1 (copy)
    local v3 = t1.Progress(p7)
    local t2 = {}

    for _, v4 in ipairs(t1.Pieces) do
        local Pieces = v3.Pieces

        if type(Pieces) == "table" and Pieces[v4] == true then
            local Given = v3.Given

            if type(Given) ~= "table" or Given[v4] ~= true then
                table.insert(t2, v4)
            end
        end
    end

    return t2
end

function t1.Found(p8) -- line: 97
    -- upvalues: t1 (copy)
    local v5 = t1.Progress(p8)
    local n2 = 0

    for _, v6 in ipairs(t1.Pieces) do
        local Pieces = v5.Pieces

        if type(Pieces) == "table" and Pieces[v6] == true then
            n2 += 1
        end
    end

    return n2
end

function t1.RollFished(p9, p10) -- line: 110
    -- upvalues: t1 (copy)
    if not t1.Active or p10 ~= t1.FishWorld then
        return nil
    end

    local v7 = p9 and p9.HorsemanQuest

    if type(v7) == "table" and not v7.Claimed then
        local v8

        for _, v9 in ipairs(t1.Fished) do
            local Pieces = v7.Pieces

            if type(Pieces) ~= "table" or Pieces[v9] ~= true then
                v8 = v9
                break
            end

            v8 = nil
        end

        if v8 then
            v7.Casts = (v7.Casts or 0) + 1

            if not (v7.Casts < t1.FishFloor and math.random() >= 1 / t1.FishOneIn) then
                return v8
            end
        end
    end

    return nil
end

function t1.State(p11) -- line: 136
    -- upvalues: t1 (copy)
    local v10 = t1.Progress(p11)

    if v10.Claimed then
        return "Claimed"
    end

    if v10.Started then
        return "Active"
    end

    return "New"
end

return t1
