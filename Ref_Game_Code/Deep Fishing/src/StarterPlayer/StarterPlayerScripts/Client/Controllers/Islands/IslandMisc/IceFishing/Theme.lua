-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local TweenService = game:GetService("TweenService")
local t1 = {}
local t2 = {
    Tide = {
        Ice = "a9ecea",
        Ridge = "7adcdc",
        Hole = "0b5b78",
        Water = "12b5c9"
    },
    Koi = {
        Ice = "f4f8fa",
        Ridge = "dfe9ee",
        Hole = "24506a",
        Water = "3f86a6"
    },
    Coral = {
        Ice = "ffd7c9",
        Ridge = "ffb9a8",
        Hole = "0a6f84",
        Water = "19c6c9"
    },
    Candy = {
        Ice = "ffc9e3",
        Ridge = "ffa6d1",
        Hole = "7a1f5c",
        Water = "b8358a"
    },
    Magma = {
        Ice = "4e2820",
        Ridge = "331a15",
        Hole = "ff6a1a",
        Water = "ffb02e"
    },
    Dune = {
        Ice = "f7dc9a",
        Ridge = "e8c070",
        Hole = "6a4512",
        Water = "c98a24"
    },
    Toxic = {
        Ice = "c8ea8a",
        Ridge = "a6d75c",
        Hole = "2b1150",
        Water = "7dff2a"
    },
    Storm = {
        Ice = "7c88c0",
        Ridge = "5d69a6",
        Hole = "12173a",
        Water = "2b3aa8"
    },
    Cosmic = {
        Ice = "8a6ad8",
        Ridge = "6c4dc2",
        Hole = "1a0b4a",
        Water = "6a2dd8"
    },
    Abyss = {
        Ice = "2a1f55",
        Ridge = "1e1640",
        Hole = "000000",
        Water = "4a0f6a"
    },
    Clockwork = {
        Ice = "b9b5aa",
        Ridge = "9a968b",
        Hole = "3a2c18",
        Water = "8a6a2a"
    }
}
local t3 = {
    Frost = Color3.fromRGB(94, 252, 255),
    Tide = Color3.fromRGB(57, 235, 200),
    Koi = Color3.fromRGB(255, 130, 95),
    Coral = Color3.fromRGB(255, 130, 150),
    Candy = Color3.fromRGB(255, 125, 215),
    Magma = Color3.fromRGB(255, 130, 40),
    Dune = Color3.fromRGB(255, 205, 110),
    Toxic = Color3.fromRGB(150, 255, 60),
    Storm = Color3.fromRGB(125, 145, 255),
    Cosmic = Color3.fromRGB(175, 115, 255),
    Abyss = Color3.fromRGB(150, 75, 225),
    Clockwork = Color3.fromRGB(205, 170, 100)
}
local t4 = {
    LakeA = { "Ice", 0.42 },
    LakeB = { "Ice", 0.42 },
    ThinIce = { "Ice", 0.5 },
    Fringe = { "Ice", 0.3 },
    Path = { "Ice", 0.18 },
    Snow = { "Ice", 0.12 },
    IceA = { "Ridge", 0.3 },
    IceB = { "Ridge", 0.3 },
    HoleWall = { "Hole", 0.7 },
    Water = { "Water", 0.55 },
    HoleVeil = { "Water", 0.6 },
    Floor = { "Hole", 0.7 }
}

local function targets(p1) -- line: 51
    -- upvalues: t4 (copy)
    local t5 = {}

    for _, descendant in ipairs(p1.Terrain:GetDescendants()) do
        if descendant:IsA("BasePart") and t4[descendant.Name] then
            table.insert(t5, descendant)
        end
    end

    table.insert(t5, p1.Map.Hole.Water)

    return t5
end

function t1.Accent(p2) -- line: 62
    -- upvalues: t3 (copy)
    return t3[p2] or t3.Frost
end

function t1.new(p3, p4) -- line: 66
    -- upvalues: t1 (copy), targets (copy)
    local t6 = {
        World = p3,
        Parts = {}
    }

    for _, v1 in ipairs((targets(p3))) do
        t6.Parts[v1] = v1.Color
    end

    for _, v2 in ipairs(p4) do
        t6.Parts[v2] = v2.Color
    end

    return (setmetatable(t6, {
        __index = t1
    }))
end

function t1.Apply(p5, p6, p7) -- line: 77
    -- upvalues: TweenService (copy), t2 (copy), t4 (copy)
    local v3 = t2[p6]
    local v4 = TweenInfo.new(1.5, Enum.EasingStyle.Sine)

    for v5, v6 in pairs(p5.Parts) do
        local v7 = t4[v5.Name]
        local v8 = if v3 then v6:Lerp(Color3.fromHex(v3[v7[1]]), v7[2]) else v6

        if p7 then
            v5.Color = v8
        else
            TweenService:Create(v5, v4, {
                Color = v8
            }):Play()
        end
    end
end

function t1.Restore(p8) -- line: 91
    for v9, v10 in pairs(p8.Parts) do
        v9.Color = v10
    end
end

return t1
