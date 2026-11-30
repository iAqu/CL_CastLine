-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)
local t1 = {}
local v1 = Color3.fromRGB(160, 225, 255)
local v2 = Vector2.new(0, 0.16)
local v3 = Vector2.new(0, -0.05)
local t2 = {
    12, 32
}
local t3 = {
    10, 18
}
local t4 = {
    0.09, 0.13
}
local t5 = {
    0.3, 0.42
}
local t6 = {
    0.38, 0.52
}
local t7 = {
    9, 15
}

local function find(p1, ...) -- line: 40
    for _, v5 in ipairs({ ... }) do
        p1 = p1 and p1:FindFirstChild(v5)
    end

    return p1
end

local function between(p2, p3) -- line: 47
    return p2:NextNumber(p3[1], p3[2])
end

function t1.Play(p4, p5, p6) -- line: 51
    -- upvalues: Kit (copy), v1 (copy), v2 (copy), v3 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy), find (copy)
    local v6 = p6

    v6 = math.clamp(p6 or 0, 0, 1)

    local v8 = "+$" .. p4.Vendors.MoneyLib.HandleMillion(p5)

    Kit.Play(p4, "PurchaseCoins", function(p7) -- line: 54
        -- upvalues: v6 (ref), v8 (copy), Kit (copy), v1 (copy), v2 (copy), v3 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy), find (copy)
        local v9 = Random.new()
        local Root = p7.Root
        local Icon = find(Kit.playerGui(), "HUD", "Left", "Stats", "Content", "Cash", "Icon")
        local v10 = if not (Icon and Icon:IsA("ImageLabel")) then "rbxassetid://138186839732653" else Icon.Image
        local v11 = Kit.glow(Root, Kit.GOLD)
        local t8 = {}

        for _ = 1, math.round((Kit.lerp(t3[1], t3[2], v6))) do
            table.insert(t8, {
                Image = Kit.glow(Root, v1),
                Start = v9:NextNumber(0, 0.06),
                Velocity = Vector2.new(v9:NextNumber(-0.6, 0.6), -v9:NextNumber(0.5, 1.2)),
                Size = v9:NextNumber(0.012, 0.024),
                Opacity = v9:NextNumber(0.5, 0.8)
            })
        end

        local t10 = {}
        local t11 = {}
        local v13 = Kit.lerp(1, 1.15, v6)

        for _ = 1, math.round((Kit.lerp(t2[1], t2[2], v6))) do
            local v15 = v9:NextNumber(0, 0.16)
            local v16 = v9:NextNumber(t5[1], t5[2])
            local v17 = v9:NextNumber(t6[1], t6[2])
            local v18 = Vector2.new(v9:NextNumber(-0.9, 0.9), -v9:NextNumber(0.9, 1.35))
            local t12 = {
                Image = Kit.image(Root, v10),
                Launch = v15,
                Rise = v16,
                Home = v17,
                Arrive = v15 + v16 + v17,
                Velocity = v18,
                Peak = v2 + v18 * v16 + Vector2.new(0, v16 * 1.3 * v16),
                Arc = v9:NextNumber(-0.08, 0.08),
                Spin = v9:NextNumber(t7[1], t7[2]),
                Phase = v9:NextNumber(0, 6.283185307179586),
                Scale = v13 * v9:NextNumber(0.85, 1.1)
            }

            table.insert(t10, t12)
            table.insert(t11, t12.Arrive)
        end

        table.sort(t11)

        local v19 = Kit.glow(Root, Color3.new(0, 0, 0))
        local v20, v21, v22 = Kit.text(Root, v8, Kit.GOLD, 0.09)

        v20.ZIndex = 5

        local v23 = Kit.lerp(t4[1], t4[2], v6)

        p7.Sounds = {
            {
                At = 0.04,
                Name = "CashRegister",
                Volume = 0.2
            },
            {
                Name = "CashCollect",
                Volume = 0.18,
                At = t11[math.ceil(#t11 / 2)]
            }
        }
        p7.EndAt = math.max(t11[#t11] + 0.15, 1.5)

        p7.Pose = function(p8) -- line: 109
            -- upvalues: p7 (copy), Icon (copy), v11 (copy), t8 (copy), t10 (copy), v19 (copy), v20 (copy), v21 (copy), v22 (copy), v23 (copy), Kit (copy), v2 (copy), v3 (copy)
            local v26, v27 = Kit.anchorOf(p7, Icon)
            local n1 = 0

            for _, v28 in ipairs(t10) do
                local v29 = p8 - v28.Launch
                local v30 = v28.Launch + v28.Rise

                if v29 < 0 or v28.Arrive <= p8 then
                    v28.Image.Visible = false

                    if v28.Arrive <= p8 then
                        n1 += math.exp(-12 * (p8 - v28.Arrive))
                    end
                else
                    local v32, v33

                    if p8 <= v30 then
                        v32 = v2 + v28.Velocity * v29 + Vector2.new(0, 1.3 * v29 * v29)
                        v33 = 0.058 * v28.Scale * Kit.outBack(Kit.clamp01(v29 / 0.12))
                    else
                        local v34 = Kit.clamp01((p8 - v30) / v28.Home)
                        local v35 = v34 * v34 * (3 - 2 * v34)
                        local v36 = v26 or v28.Peak + Vector2.new(0, 1)
                        local v37 = v36 - v28.Peak
                        local v38 = if v37.Magnitude > 0 then Vector2.new(-v37.Y, v37.X).Unit else Vector2.zero

                        v32 = v28.Peak:Lerp(v36, v35) + v38 * v28.Arc * math.sin(3.141592653589793 * v34)
                        v33 = Kit.lerp(0.058 * v28.Scale, if v27 then v27 * 0.9 else 0.029, v35)
                    end

                    local v45 = math.max(math.abs((math.cos(v28.Spin * p8 + v28.Phase))), 0.2)

                    Kit.place(p7, v28.Image, v32, v33 * v45, v33)
                    v28.Image.ImageTransparency = 0
                    v28.Image.Visible = true
                end
            end

            v11.Visible = v26 ~= nil and n1 > 0.01

            if v26 and v27 then
                Kit.place(p7, v11, v26, v27 * 2.6)
                v11.ImageTransparency = 1 - math.min(n1, 1) * 0.75
            end

            for _, v47 in ipairs(t8) do
                local v48 = p8 - v47.Start
                local v49 = v48 >= 0 and v48 <= 0.5

                v47.Image.Visible = v49

                if v49 then
                    Kit.place(p7, v47.Image, v2 + v47.Velocity * v48 + Vector2.new(0, 1.5 * v48 * v48), v47.Size)
                    v47.Image.ImageTransparency = 1 - v47.Opacity * (1 - v48 / 0.5)
                end
            end

            local v50 = Kit.phase(p8, 0.04, 0.24)
            local v51 = Kit.phase(p8, 1.15, 0.35)
            local v52 = Kit.lerp(1.7, 1, Kit.outBack(v50))
            local v53, v54

            if v51 > 0 then
                local v55 = Kit.inOutSine(v51)

                v53 = v3:Lerp(v26 or v3 + Vector2.new(0, 0.3), v55)
                v54 = v52 * Kit.lerp(1, 0.3, v55)
            else
                v54 = v52
                v53 = v3
            end

            Kit.place(p7, v20, v53, v23 * 6, v23)

            local v57 = if p8 < 0.04 then 0 else Kit.phase(p8, 0.04, 0.12) * (1 - v51)

            v19.Visible = v57 > 0
            Kit.place(p7, v19, v53, v23 * 8 * v54, v23 * 3 * v54)
            v19.ImageTransparency = 1 - 0.35 * v57
            v22.Scale = v54
            Kit.fadeText(v20, v21, if p8 < 0.04 then 1 else math.max(1 - Kit.phase(p8, 0.04, 0.08), v51))
        end
    end)
end

return t1
