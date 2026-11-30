-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Default = "World 1",
    Playlists = {
        ["World 1"] = "World 1",
        ["World 2"] = "World 2",
        ["World 3"] = "World 3",
        ["World 4"] = "World 4",
        ["World 5"] = "World 5",
        Pond = "Pond",
        Halloween = "World Spooky"
    },
    Override = nil,
    Boat = "Boat",
    BoatDelay = 20,
    StartBuckets = { 5, 15, 30, 60 },
    MemoryBuckets = { 1000, 1500, 2000, 2500, 3000 },
    Bucket = function(p1, p2, p3) -- Bucket | line: 32
        local n1 = 0

        for _, v1 in ipairs(p2) do
            if p1 < v1 then
                if n1 == 0 then
                    return (string.format("<%d%s", v1, p3))
                end

                return (string.format("%d-%d%s", n1, v1, p3))
            end

            n1 = v1
        end

        return string.format("%d%s+", n1, p3)
    end
}

function t1.Labels(p4, p5) -- line: 43
    -- upvalues: t1 (copy)
    local t2 = {}
    local n2 = 0

    for _, v2 in ipairs(p4) do
        t2[t1.Bucket(n2, p4, p5)] = true
        n2 = v2
    end

    t2[t1.Bucket(n2, p4, p5)] = true

    return t2
end

return t1
