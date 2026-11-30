-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)
local t1 = {}
local t2 = {
    VIP = {
        Chip = "VIP",
        Card = "VIP"
    },
    ["Mega Lucky"] = {
        Chip = "MegaLuck",
        Card = "MegaLucky"
    },
    ["Ultra Lucky"] = {
        Chip = "UltraLuck",
        Card = "UltraLucky"
    },
    Lucky = {
        Chip = "Lucky",
        Card = "Lucky"
    },
    ["Super Lucky"] = {
        Chip = "SuperLucky",
        Card = "SuperLucky"
    },
    ["More Mutation"] = {
        Chip = "MutationLucky",
        Card = "MoreMutation"
    },
    ["x2 Coins"] = {
        Chip = "DoubleCoins",
        Card = "DoubleCoins"
    },
    ["x2 XP"] = {
        Chip = "DoubleXP",
        Card = "DoubleXP"
    },
    ["Fish Magnet"] = {
        Card = "FishMagnet"
    },
    ["+1 Pet Equip"] = {
        Card = "ExtraPet"
    },
    ["Auto Sell"] = {
        Panel = "AutoSell"
    }
}
local t3 = {
    "GPBig",
    "GPSmall"
}
local v1 = Vector2.new(0, -0.13)
local v2 = Vector2.new(0, -0.155)
local v3 = Vector2.new(0, 0.135)
local t4 = {
    0.24, 0.4
}
local t5 = {
    0.035, 0.07
}

local function find(p1, ...) -- line: 59
    for _, v5 in ipairs({ ... }) do
        p1 = p1 and p1:FindFirstChild(v5)
    end

    return p1
end

local function chipOf(p2) -- line: 66
    -- upvalues: Kit (copy), find (copy)
    local HUD = find(Kit.playerGui(), "HUD")
    local v6 = HUD and HUD:FindFirstChild("Boosts", true)
    local v7 = p2.Chip and v6 and v6:FindFirstChild(p2.Chip)

    return if v7 and v7:IsA("GuiObject") then v7 else nil
end

local function iconOf(p3, p4) -- line: 73
    -- upvalues: Kit (copy), t3 (copy), find (copy)
    if p4 and (p4:IsA("ImageButton") or p4:IsA("ImageLabel")) then
        return p4.Image
    end

    local Interfaces = find(Kit.playerGui(), "Interfaces")

    if p3.Card and Interfaces then
        local Shop = Interfaces:FindFirstChild("Shop")

        for _, v8 in ipairs(t3) do
            local Icon = find(Shop and Shop:FindFirstChild(v8, true), p3.Card, "Icon")

            if Icon and Icon:IsA("ImageLabel") then
                return Icon.Image
            end
        end
    end

    local v10 = p3.Panel and find(Interfaces, p3.Panel, "Header", "Icon")

    return if v10 and v10:IsA("ImageLabel") then v10.Image else nil
end

function t1.Play(p5, p6) -- line: 95
    -- upvalues: Kit (copy), t2 (copy), v1 (copy), v2 (copy), v3 (copy), t4 (copy), t5 (copy), chipOf (copy), iconOf (copy)
    local v11 = t2[p6] or {}

    Kit.Play(p5, "PurchasePass", function(p7) -- line: 97
        -- upvalues: p6 (copy), v11 (copy), Kit (copy), v1 (copy), v2 (copy), v3 (copy), t4 (copy), t5 (copy), chipOf (copy), iconOf (copy)
        local v12 = Random.new()
        local Root = p7.Root
        local v13 = chipOf(v11)
        local v14 = Kit.glow(Root, Color3.new(0, 0, 0))
        local t6 = {}

        for i = 1, 7 do
            local v15 = Kit.image(Root, "rbxassetid://139894671778338", Kit.GOLD)

            v15.ScaleType = Enum.ScaleType.Stretch
            table.insert(t6, {
                Image = v15,
                Angle = (i - 1) * 360 / 7 + v12:NextNumber(-18, 18),
                Length = v12:NextNumber(t4[1], t4[2]),
                Width = v12:NextNumber(t5[1], t5[2]),
                Opacity = v12:NextNumber(0.3, 0.55)
            })
        end

        local v16 = Kit.glow(Root, Kit.GOLD)
        local v17 = Kit.image(Root, iconOf(v11, v13) or "")

        v17.ZIndex = 2

        local v18 = Kit.glow(Root, Kit.GOLD)

        v18.ZIndex = 3

        local v19, v20 = Kit.text(Root, string.upper(p6), Color3.new(1, 1, 1), 0.1)

        v19.ZIndex = 4

        local v21, v22, v23 = Kit.text(Root, "UNLOCKED!", Kit.GOLD, 0.1)

        v21.Rotation = -6
        v21.ZIndex = 5

        local t8 = {}

        for _ = 1, 8 do
            local v24 = if v12:NextNumber() < 0.5 then -1 else 1

            table.insert(t8, {
                Image = Kit.glow(Root, Color3.new(1, 0.95, 0.75)),
                Velocity = Vector2.new(v24 * v12:NextNumber(0.5, 1.1), v12:NextNumber(-0.35, 0.15)),
                From = v1 + v3 + Vector2.new(v24 * v12:NextNumber(0.05, 0.16), 0),
                Size = v12:NextNumber(0.012, 0.022),
                Life = 0.4 * v12:NextNumber(0.7, 1)
            })
        end

        p7.Sounds = {
            {
                At = 0.30000000000000004,
                Name = "DailyClaim",
                Volume = 0.22
            },
            {
                At = 1.75,
                Name = "BrightPop",
                Volume = 0.22
            }
        }
        p7.EndAt = 2

        p7.Pose = function(p8) -- line: 147
            -- upvalues: p7 (copy), v13 (copy), v14 (copy), t6 (copy), v16 (copy), v17 (copy), v18 (copy), v19 (copy), v20 (copy), v21 (copy), v22 (copy), v23 (copy), t8 (copy), Kit (copy), v1 (copy), v2 (copy), v3 (copy)
            local v25, v26 = Kit.anchorOf(p7, v13)
            local v27 = Kit.phase(p8, 0, 0.22)
            local v28 = Kit.inOutSine(Kit.phase(p8, 1.35, 0.4))
            local v29 = Kit.phase(p8, 1.35, 0.15)
            local v30 = v1
            local v31 = Kit.lerp(1.5, 1, Kit.outBack(v27))
            local v32 = Kit.clamp01(v27 / 0.35)
            local v33 = p8 - 0.30000000000000004

            if v33 >= 0 then
                v31 *= 1 - math.exp(v33 * -14) * 0.07 * math.cos(v33 * 18)
            end

            if v28 > 0 then
                if not v25 or not v26 then
                    v31 *= 1 + 0.2 * v28
                    v32 *= 1 - v28
                else
                    v30 = v1:Lerp(v25, v28) - Vector2.new(0, math.sin(3.141592653589793 * v28) * 0.1)
                    v31 *= Kit.lerp(1, v26 * 0.9 / 0.22, v28)
                    v32 *= 1 - Kit.clamp01((v28 - 0.85) / 0.15)
                end
            end

            v17.Visible = v32 > 0
            Kit.place(p7, v17, v30, 0.22 * v31)
            v17.Rotation = Kit.lerp(-14, 0, Kit.outBack(v27))
            v17.ImageTransparency = 1 - v32
            v16.Visible = v32 > 0
            Kit.place(p7, v16, v30, 0.528 * v31)
            v16.ImageTransparency = 1 - 0.55 * v32 * (1 - v28)
            v14.Visible = v32 > 0
            Kit.place(p7, v14, v1, 0.7040000000000001)
            v14.ImageTransparency = 1 - 0.4 * v32 * (1 - v28)

            local v39 = Kit.phase(p8, 0.26000000000000006, 0.22)

            for _, v40 in ipairs(t6) do
                local v41 = v40.Angle + p8 * 14
                local v42 = math.rad(v41)
                local v44 = math.max(v40.Length * Kit.outBack(v39), 0.001)
                local Image = v40.Image

                if v39 > 0 then
                    Image.Visible = v28 < 1
                else
                    Image.Visible = false
                end

                Kit.place(p7, v40.Image, v30 + Vector2.new(math.sin(v42), -math.cos(v42)) * (v44 / 2 + 0.066), v40.Width, v44)
                v40.Image.Rotation = v41 + 180
                v40.Image.ImageTransparency = 1 - v40.Opacity * v39 * (1 - v28)
            end

            v18.Visible = v25 ~= nil and p8 >= 1.75

            if v25 and v26 and p8 >= 1.75 then
                Kit.place(p7, v18, v25, v26 * 2.6)
                v18.ImageTransparency = 1 - math.exp((p8 - 1.75) * -10) * 0.8
            end

            Kit.place(p7, v19, v1 + v2, 0.55, 0.055)
            Kit.fadeText(v19, v20, (math.max(1 - Kit.phase(p8, 0.08, 0.12), v29)))

            local v48 = Kit.phase(p8, 0.16, 0.14)
            local v49 = Kit.lerp(2.3, 1, v48 * v48)

            if v33 >= 0 then
                v49 *= 1 - math.exp(v33 * -16) * 0.05 * math.cos(v33 * 20)
            end

            Kit.place(p7, v21, v1 + v3, 0.5950000000000001, 0.085)
            v23.Scale = v49
            Kit.fadeText(v21, v22, if p8 < 0.16 then 1 else math.max(1 - Kit.phase(p8, 0.16, 0.05), v29))

            for _, v55 in ipairs(t8) do
                local v56 = p8 - 0.30000000000000004
                local v57 = v56 >= 0 and v56 <= v55.Life

                v55.Image.Visible = v57

                if v57 then
                    Kit.place(p7, v55.Image, v55.From + v55.Velocity * (1 - math.exp(v56 * -6)) / 6, v55.Size)
                    v55.Image.ImageTransparency = 1 - 0.9 * (1 - v56 / v55.Life)
                end
            end
        end
    end)
end

function t1.Names(_) -- line: 226
    -- upvalues: t2 (copy)
    local t10 = {}

    for v59 in pairs(t2) do
        table.insert(t10, v59)
    end

    table.sort(t10)

    return t10
end

return t1
