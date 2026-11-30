-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local WorldsConfig = require(script.Parent.WorldsConfig)
local t1 = {
    World = "Pond",
    Model = "DecorStall",
    LeverModel = "LeaverModel",
    BuyRange = 14,
    SpinRange = 14,
    SpinSeconds = 3,
    Prices = {
        Common = 25000,
        Uncommon = 1E+05,
        Rare = 5E+05,
        Epic = 2500000,
        Legendary = 2.5E+07
    },
    PriceOverrides = {
        ["Fish Tank"] = 3.5E+07
    },
    SpinPrices = { 10000, 1E+07, 2.5E+08, 1E+09 },
    Slots = {
        {
            Common = 60,
            Uncommon = 35,
            Rare = 5
        },
        {
            Rare = 70,
            Epic = 25,
            Legendary = 5
        },
        {
            Common = 60,
            Uncommon = 35,
            Rare = 5
        }
    },
    Pool = {
        Common = {
            "Fence",
            "Flower",
            "Flower Bush",
            "Grass",
            "Log Seat",
            "Small Bush",
            "Small Crate",
            "Stone Cluster",
            "Berry Bush",
            "Blossom Bush",
            "Blueberry Bush",
            "Cobble Path",
            "Flat Rock",
            "Flower Pot",
            "Ground Lantern",
            "Lily Pads",
            "Log Fence",
            "Picket Fence",
            "Plank Path",
            "Rail Fence",
            "Rock Pile",
            "Rose Bush",
            "Stone Path",
            "Water Tile",
            "Woven Fence",
            "Reed Patch",
            "Stepping Stones",
            "Snow Tile",
            "Ice Tile",
            "Snowy Path",
            "Snow Angel",
            "Snow Drift",
            "Snowball Pile",
            "Snowy Fence",
            "Snowy Bush"
        },
        Uncommon = {
            "Bait Bucket",
            "Barrel",
            "Bench",
            "Big Bush",
            "Big Crate",
            "Big Stone",
            "Latern",
            "Tiki Torch",
            "Banner Pole",
            "Boardwalk",
            "Bunting",
            "Fish Bowl",
            "Flower Bed",
            "Hanging Sign",
            "Lantern Post",
            "Log Bench",
            "Mossy Boulder",
            "Park Bench",
            "Picnic Table",
            "Plank Bridge",
            "Pond Sign",
            "Stone Fence",
            "Stone Planter",
            "Stone Wall",
            "Street Lamp",
            "Trading Hub Bench",
            "Wooden Wall",
            "Cactus",
            "Giant Fern",
            "Mailbox",
            "Picnic Blanket",
            "Snowy Bench",
            "Snowy Lamp",
            "Snowy Log",
            "Icicle Rock",
            "Ski Rack",
            "Sled",
            "Frozen Lantern"
        },
        Rare = {
            "BBQ Grill",
            "Campfire",
            "Camping Chair",
            "Hanging Flag",
            "Rod Rack",
            "Umbrella",
            "Arched Bridge",
            "Birch Tree",
            "Blossom Tree",
            "Cookout Campfire",
            "Double Street Lamp",
            "Fairy Light Rock",
            "Fairy Lights",
            "Fir Tree",
            "Mini Pond",
            "Oak Tree",
            "Rock Spire",
            "Stone Balustrade",
            "Stone Lantern",
            "T-Campfire",
            "Treasure Chest",
            "Anchor",
            "Fishing Net",
            "Frozen Pine",
            "Hammock",
            "Ice Sculpture",
            "Ship Wheel",
            "Swing Set",
            "Tent",
            "Frosty Snowman",
            "Ice Crystals",
            "Ice Fishing Hole",
            "Snow Fort",
            "Penguin Statue",
            "Snowy Campfire",
            "Snow Globe",
            "Ice Rink",
            "Frost Obelisk",
            "Frozen Chest"
        },
        Epic = {
            "Fish Drying Rack",
            "Flags",
            "Frog on a Rock",
            "Tree",
            "Aquarium",
            "Fish Statue",
            "Fishing Hut",
            "Koi Statue",
            "Mounted Fish Trophy",
            "Open Treasure Chest",
            "Small Waterfall",
            "Step Cascade",
            "Stone Fountain",
            "Fish Skeleton",
            "Giant Hook",
            "Jungle Idol",
            "Sandstone Arch",
            "Water Wheel",
            "Wishing Well",
            "Igloo",
            "Ice Throne",
            "Frozen Fountain",
            "Ice Arch",
            "Polar Bear Statue"
        },
        Legendary = { "Fish Totem Pole", "Heron Statue", "Fish Spout Fountain", "Fish Tank" }
    },
    DisplayNames = {
        Latern = "Lantern"
    }
}
local t2 = {
    "Common",
    "Uncommon",
    "Rare",
    "Epic",
    "Legendary"
}
local t3 = {}

for v1, v2 in pairs(t1.Pool) do
    for _, v3 in ipairs(v2) do
        t3[v3] = v1
    end
end

function t1.RarityOf(p1) -- line: 88
    -- upvalues: t3 (copy)
    return t3[p1]
end

function t1.PriceOf(p2) -- line: 92
    -- upvalues: t1 (copy), t3 (copy)
    local v4 = t3[p2]

    return v4 and (t1.PriceOverrides[p2] or t1.Prices[v4])
end

function t1.DisplayName(p3) -- line: 97
    -- upvalues: t1 (copy)
    return t1.DisplayNames[p3] or p3
end

function t1.SpinPrice(p4) -- line: 101
    -- upvalues: WorldsConfig (copy), t1 (copy)
    local v5 = WorldsConfig.BestFishingWorld(p4)
    local v7 = math.clamp(v5 and v5.WorldNumber or 1, 1, #t1.SpinPrices)

    return t1.SpinPrices[v7]
end

local function pickRarity(p5, p6) -- line: 107
    -- upvalues: t2 (copy)
    local n1 = 0

    for _, v8 in ipairs(t2) do
        n1 += p6[v8] or 0
    end

    local v9 = p5:NextNumber() * n1

    for _, v10 in ipairs(t2) do
        v9 -= p6[v10] or 0

        if v9 < 0 and p6[v10] then
            return v10
        end
    end

    local v11 = "Common"

    for _, v12 in ipairs(t2) do
        if p6[v12] then
            v11 = v12
        end
    end

    return v11
end

function t1.Roll(p7) -- line: 128
    -- upvalues: t1 (copy), pickRarity (copy)
    local t4 = {}
    local t5 = {}

    for v13, v14 in ipairs(t1.Slots) do
        local v15 = pickRarity(p7, v14)
        local t6 = {}

        for _, v16 in ipairs(t1.Pool[v15]) do
            if not t5[v16] then
                table.insert(t6, v16)
            end
        end

        local v17 = t6[p7:NextInteger(1, #t6)]

        t5[v17] = true
        t4[v13] = v17
    end

    return t4
end

function t1.Offer(p8) -- line: 145
    local v18 = type(p8) == "table" and p8.DecorStall

    if type(v18) == "table" and type(v18.Offer) == "table" then
        local Offer = v18.Offer

        if type(v18.Bought) == "table" then
            return Offer, v18.Bought
        end

        return Offer, {}
    end

    return nil, {}
end

return t1
