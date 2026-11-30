-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local t1 = {
    Layouts = 3,
    MaxPerLayout = 250,
    MoveSnap = 0.5,
    RotateSnap = 15,
    RotateStep = 45,
    Storage = 500,
    SellShare = 0.2,
    SellRange = 14,
    Bin = "DecorBin",
    Sink = {
        Default = 0.25,
        Tree = 0.6,
        ["Stone Path"] = 0,
        ["Cobble Path"] = 0,
        ["Plank Path"] = 0,
        ["Water Tile"] = 0,
        ["Lily Pads"] = 0,
        ["Mini Pond"] = 0,
        ["Picnic Blanket"] = 0,
        ["Snow Tile"] = 0,
        ["Ice Tile"] = 0,
        ["Snowy Path"] = 0,
        ["Snow Angel"] = 0,
        ["Ice Rink"] = 0
    },
    Scripted = {
        ["Fish Tank"] = "FishDisplay",
        Aquarium = "FishDisplay",
        ["Park Bench"] = "Seat",
        ["Log Bench"] = "Seat",
        ["Trading Hub Bench"] = "Seat"
    },
    Stateful = {
        FishDisplay = true
    },
    FishTanks = {
        ["Fish Tank"] = {
            Fit = 3.6,
            X = 1,
            Y = 0.8,
            Level = -2.6,
            Z = 0.6
        },
        Aquarium = {
            Fit = 1.7,
            Room = 1.8,
            X = 1.8,
            Y = 0.3,
            Level = 0.27,
            Z = 0.15
        }
    },
    Mounts = {
        ["Lily Pads"] = {
            On = "Water Tile",
            Lift = 0.3
        }
    }
}

t1.Messages = {
    Layout = "That layout couldn't be saved",
    Entry = "That layout couldn't be saved",
    Owned = "You don't own enough of that decoration",
    Area = "A decoration is off the build area",
    Blocked = "A decoration is in the way of something",
    Overlap = "Two decorations overlap",
    Home = "You can only decorate your own pond",
    Storage = "Decoration storage full",
    Placed = "Remove it from your pond first",
    NoFish = "Hold a fish to display it",
    Mount = "Lily pads go on a water tile",
    Full = string.format("A layout holds at most %d decorations", t1.MaxPerLayout)
}
t1.Palette = {
    Color3.fromRGB(255, 255, 255),
    Color3.fromRGB(40, 40, 40),
    Color3.fromRGB(230, 60, 60),
    Color3.fromRGB(255, 150, 40),
    Color3.fromRGB(255, 220, 60),
    Color3.fromRGB(110, 200, 80),
    Color3.fromRGB(40, 140, 70),
    Color3.fromRGB(70, 170, 255),
    Color3.fromRGB(40, 80, 200),
    Color3.fromRGB(160, 90, 220),
    Color3.fromRGB(255, 130, 190),
    Color3.fromRGB(140, 95, 60)
}
t1.Starter = {
    {
        Name = "Tree",
        X = 42.5,
        Z = 42.5,
        R = 75
    },
    {
        Name = "Tree",
        X = -53.5,
        Z = 31,
        R = 60
    },
    {
        Name = "Tree",
        X = 44,
        Z = -44,
        R = 255
    },
    {
        Name = "Big Bush",
        X = 57.5,
        Z = -7.5,
        R = 15
    },
    {
        Name = "Big Bush",
        X = -49,
        Z = -30,
        R = 240
    },
    {
        Name = "Big Stone",
        X = 50.5,
        Z = 14.5,
        R = 240
    },
    {
        Name = "Big Stone",
        X = -39.5,
        Z = 39.5,
        R = 150
    },
    {
        Name = "Big Stone",
        X = -41,
        Z = -40.5,
        R = 150
    },
    {
        Name = "Big Stone",
        X = 51,
        Z = -31,
        R = 315
    },
    {
        Name = "Grass",
        X = 75,
        Z = 38,
        R = 60
    },
    {
        Name = "Grass",
        X = -30.5,
        Z = 44,
        R = 15
    },
    {
        Name = "Grass",
        X = -26.5,
        Z = -62,
        R = 165
    },
    {
        Name = "Grass",
        X = 36,
        Z = -62.5,
        R = 0
    },
    {
        Name = "Grass",
        X = 69,
        Z = -1.5,
        R = 150
    },
    {
        Name = "Stone Cluster",
        X = 43,
        Z = 29,
        R = 15
    },
    {
        Name = "Stone Cluster",
        X = -37,
        Z = 45.5,
        R = 165
    },
    {
        Name = "Stone Cluster",
        X = -35,
        Z = -39.5,
        R = 120
    },
    {
        Name = "Small Bush",
        X = 38,
        Z = 37,
        R = 75
    },
    {
        Name = "Small Bush",
        X = 39.5,
        Z = 50,
        R = 120
    },
    {
        Name = "Small Bush",
        X = -48,
        Z = 36,
        R = 75
    },
    {
        Name = "Small Bush",
        X = -59.5,
        Z = 29.5,
        R = 345
    },
    {
        Name = "Small Bush",
        X = 37,
        Z = -47.5,
        R = 345
    },
    {
        Name = "Small Bush",
        X = 50.5,
        Z = -39.5,
        R = 240
    },
    {
        Name = "Small Bush",
        X = 14.5,
        Z = 54,
        R = 135
    },
    {
        Name = "Small Bush",
        X = 1,
        Z = 61.5,
        R = 330
    },
    {
        Name = "Flower Bush",
        X = 67,
        Z = 6,
        R = 30
    },
    {
        Name = "Flower Bush",
        X = -51.5,
        Z = -24,
        R = 90
    },
    {
        Name = "Flower Bush",
        X = 11,
        Z = 65.5,
        R = 60
    },
    {
        Name = "Small Crate",
        X = 24,
        Z = -30,
        R = 315
    },
    {
        Name = "Small Crate",
        X = -30.5,
        Z = -24.5,
        R = 135
    },
    {
        Name = "Tree",
        X = -63,
        Z = -50,
        R = 60
    },
    {
        Name = "Big Bush",
        X = 67.5,
        Z = 48,
        R = 120
    },
    {
        Name = "Big Stone",
        X = -22,
        Z = -80,
        R = 45
    },
    {
        Name = "Stone Cluster",
        X = -56,
        Z = -42,
        R = 225
    },
    {
        Name = "Stone Cluster",
        X = 58,
        Z = -41,
        R = 75
    },
    {
        Name = "Small Bush",
        X = -57,
        Z = -56,
        R = 255
    },
    {
        Name = "Small Bush",
        X = -70,
        Z = -46,
        R = 105
    },
    {
        Name = "Small Bush",
        X = 72,
        Z = 42,
        R = 150
    },
    {
        Name = "Small Bush",
        X = 26,
        Z = 57,
        R = 345
    },
    {
        Name = "Grass",
        X = 70,
        Z = 60,
        R = 15
    },
    {
        Name = "Grass",
        X = -64,
        Z = -36.5,
        R = 0
    },
    {
        Name = "Grass",
        X = 14.5,
        Z = -78,
        R = 75
    },
    {
        Name = "Flower Bush",
        X = 58,
        Z = 56,
        R = 165
    },
    {
        Name = "Flower Bush",
        X = -61,
        Z = -62,
        R = 30
    },
    {
        Name = "Tree",
        X = -94.5,
        Z = 86,
        R = 30
    },
    {
        Name = "Tree",
        X = 127.5,
        Z = 37.5,
        R = 255
    },
    {
        Name = "Tree",
        X = -101.5,
        Z = 9,
        R = 90
    },
    {
        Name = "Tree",
        X = -114,
        Z = -48.5,
        R = 0
    },
    {
        Name = "Tree",
        X = 100,
        Z = -39.5,
        R = 165
    },
    {
        Name = "Tree",
        X = -96.5,
        Z = 44.5,
        R = 0
    },
    {
        Name = "Big Bush",
        X = -61,
        Z = 65.5,
        R = 195
    },
    {
        Name = "Big Bush",
        X = 106.5,
        Z = 62,
        R = 195
    },
    {
        Name = "Big Bush",
        X = 100.5,
        Z = 11,
        R = 300
    },
    {
        Name = "Big Bush",
        X = -84.5,
        Z = -19.5,
        R = 210
    },
    {
        Name = "Big Bush",
        X = -3,
        Z = 85.5,
        R = 345
    },
    {
        Name = "Big Bush",
        X = 105,
        Z = -14,
        R = 75
    },
    {
        Name = "Big Bush",
        X = -77,
        Z = 6,
        R = 75
    },
    {
        Name = "Big Stone",
        X = -29,
        Z = 90,
        R = 195
    },
    {
        Name = "Big Stone",
        X = 21,
        Z = 89,
        R = 300
    },
    {
        Name = "Big Stone",
        X = -84.5,
        Z = 67.5,
        R = 225
    },
    {
        Name = "Big Stone",
        X = 102.5,
        Z = 39.5,
        R = 120
    },
    {
        Name = "Big Stone",
        X = 127.5,
        Z = 11.5,
        R = 195
    },
    {
        Name = "Big Stone",
        X = -91,
        Z = -50.5,
        R = 255
    },
    {
        Name = "Big Stone",
        X = 57,
        Z = 79.5,
        R = 210
    },
    {
        Name = "Grass",
        X = 89,
        Z = -5.5,
        R = 210
    },
    {
        Name = "Grass",
        X = 86.5,
        Z = 23.5,
        R = 120
    },
    {
        Name = "Grass",
        X = -102,
        Z = -35.5,
        R = 180
    },
    {
        Name = "Grass",
        X = -109,
        Z = -23.5,
        R = 285
    },
    {
        Name = "Grass",
        X = -58.5,
        Z = -80.5,
        R = 0
    },
    {
        Name = "Grass",
        X = 84.5,
        Z = 51,
        R = 165
    },
    {
        Name = "Grass",
        X = -106.5,
        Z = 59.5,
        R = 45
    },
    {
        Name = "Grass",
        X = -108.5,
        Z = 25,
        R = 90
    },
    {
        Name = "Grass",
        X = -44,
        Z = 73,
        R = 60
    },
    {
        Name = "Grass",
        X = -67.5,
        Z = 48.5,
        R = 270
    },
    {
        Name = "Grass",
        X = 119,
        Z = 50.5,
        R = 210
    },
    {
        Name = "Grass",
        X = 36,
        Z = 77.5,
        R = 300
    },
    {
        Name = "Grass",
        X = -80.5,
        Z = 54.5,
        R = 270
    },
    {
        Name = "Grass",
        X = 92.5,
        Z = -21,
        R = 150
    },
    {
        Name = "Grass",
        X = 113.5,
        Z = 25.5,
        R = 285
    },
    {
        Name = "Grass",
        X = 54,
        Z = -60,
        R = 330
    },
    {
        Name = "Grass",
        X = 84.5,
        Z = 71.5,
        R = 135
    },
    {
        Name = "Grass",
        X = 82,
        Z = 36,
        R = 270
    },
    {
        Name = "Stone Cluster",
        X = 14,
        Z = 77.5,
        R = 105
    },
    {
        Name = "Stone Cluster",
        X = -62,
        Z = 11.5,
        R = 180
    },
    {
        Name = "Stone Cluster",
        X = -44,
        Z = -74,
        R = 240
    },
    {
        Name = "Stone Cluster",
        X = -31.5,
        Z = 62.5,
        R = 300
    },
    {
        Name = "Stone Cluster",
        X = -80,
        Z = -32.5,
        R = 90
    },
    {
        Name = "Stone Cluster",
        X = 127.5,
        Z = -4,
        R = 345
    },
    {
        Name = "Stone Cluster",
        X = -79.5,
        Z = 89,
        R = 270
    },
    {
        Name = "Stone Cluster",
        X = 13.5,
        Z = -94,
        R = 165
    },
    {
        Name = "Stone Cluster",
        X = 112,
        Z = -30,
        R = 15
    },
    {
        Name = "Flower Bush",
        X = -102.5,
        Z = -57,
        R = 210
    },
    {
        Name = "Flower Bush",
        X = 39,
        Z = -78,
        R = 225
    },
    {
        Name = "Flower Bush",
        X = 89,
        Z = 10.5,
        R = 45
    },
    {
        Name = "Flower Bush",
        X = 86,
        Z = 40.5,
        R = 180
    },
    {
        Name = "Flower Bush",
        X = -98,
        Z = 69.5,
        R = 135
    },
    {
        Name = "Flower Bush",
        X = -90,
        Z = 12.5,
        R = 30
    },
    {
        Name = "Flower Bush",
        X = 102,
        Z = -2,
        R = 90
    },
    {
        Name = "Flower Bush",
        X = 72.5,
        Z = 16.5,
        R = 195
    },
    {
        Name = "Flower Bush",
        X = 71,
        Z = 76.5,
        R = 255
    },
    {
        Name = "Flower Bush",
        X = 34,
        Z = 57,
        R = 345
    },
    {
        Name = "Flower Bush",
        X = -108,
        Z = 47.5,
        R = 45
    },
    {
        Name = "Small Crate",
        X = -45.5,
        Z = 58,
        R = 165
    },
    {
        Name = "Small Crate",
        X = 39,
        Z = 6,
        R = 345
    },
    {
        Name = "Small Crate",
        X = 29,
        Z = -84.5,
        R = 30
    },
    {
        Name = "Small Bush",
        X = 98,
        Z = 49,
        R = 210
    },
    {
        Name = "Small Bush",
        X = -7,
        Z = 73.5,
        R = 105
    },
    {
        Name = "Small Bush",
        X = 29,
        Z = 42,
        R = 315
    },
    {
        Name = "Small Bush",
        X = -39,
        Z = -82.5,
        R = 45
    },
    {
        Name = "Small Bush",
        X = -39,
        Z = -62.5,
        R = 45
    },
    {
        Name = "Small Bush",
        X = 130.5,
        Z = 24.5,
        R = 300
    },
    {
        Name = "Small Bush",
        X = -80,
        Z = 35.5,
        R = 345
    },
    {
        Name = "Small Bush",
        X = 78,
        Z = -47.5,
        R = 135
    },
    {
        Name = "Small Bush",
        X = -81.5,
        Z = -3.5,
        R = 120
    },
    {
        Name = "Small Bush",
        X = 103,
        Z = 22.5,
        R = 45
    },
    {
        Name = "Small Bush",
        X = 27.5,
        Z = -75,
        R = 255
    },
    {
        Name = "Small Bush",
        X = 45.5,
        Z = 60.5,
        R = 30
    },
    {
        Name = "Small Bush",
        X = 21,
        Z = -89.5,
        R = 120
    },
    {
        Name = "Small Bush",
        X = -30,
        Z = -87,
        R = 300
    },
    {
        Name = "Small Bush",
        X = 84.5,
        Z = -36.5,
        R = 45
    },
    {
        Name = "Small Bush",
        X = -69.5,
        Z = 67.5,
        R = 150
    },
    {
        Name = "Small Bush",
        X = 119.5,
        Z = 2.5,
        R = 75
    },
    {
        Name = "Small Bush",
        X = 45.5,
        Z = -54,
        R = 195
    },
    {
        Name = "Small Bush",
        X = 53,
        Z = -53.5,
        R = 240
    },
    {
        Name = "Small Bush",
        X = 34,
        Z = 90,
        R = 180
    }
}

return t1
