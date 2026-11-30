-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HideAll = require(ReplicatedStorage.Shared.Modules.UI.HideAll)
local Kit = require(script.Parent.Kit)
local t1 = {}
local v1 = Color3.fromRGB(120, 255, 120)
local v2 = Color3.fromRGB(220, 255, 205)
local t2 = {
    Cash = { "HUD", "Left", "Stats", "Content", "Cash", "Icon" },
    Items = { "HUD", "Footer", "Hotbar", "Inventory" },
    Rods = { "HUD", "Footer", "Hotbar", "RodInventory" }
}
local v3 = Vector2.new(0, -0.06)
local v4 = Vector2.new(0, 0.3)
local v5 = Vector2.new(0, -0.19)
local v6 = Vector2.new(0, 0.18)
local t3 = {
    0.22, 0.4
}
local t4 = {
    0.03, 0.065
}

local function find(p1, p2) -- line: 51
    for _, v8 in ipairs(p2) do
        p1 = p1 and p1:FindFirstChild(v8)
    end

    return p1
end

function t1.Play(p3, p4) -- line: 58
    -- upvalues: HideAll (copy), Kit (copy), v1 (copy), v2 (copy), t2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), t3 (copy), t4 (copy)
    Kit.Play(p3, "DailyBurst", function(p5) -- line: 59
        -- upvalues: p4 (copy), HideAll (copy), Kit (copy), v1 (copy), v2 (copy), t2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), t3 (copy), t4 (copy)
        local v9 = Random.new()
        local Root = p5.Root
        local v10 = Kit.playerGui()
        local v11 = t2[p4.Home] or t2.Items
        local v12 = v10

        for _, v13 in ipairs(v11) do
            v12 = v12 and v12:FindFirstChild(v13)
        end

        local Cash = t2.Cash

        for _, v14 in ipairs(Cash) do
            v10 = v10 and v10:FindFirstChild(v14)
        end

        local v15 = if not (v10 and v10:IsA("ImageLabel")) then "rbxassetid://138186839732653" else v10.Image
        local v16 = Kit.new("Frame", {
            Active = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.new(0, 0, 0)
        }, Root)
        local v17 = Kit.glow(Root, Color3.new(0, 0, 0))
        local t5 = {}

        for i = 1, 8 do
            local v19 = Kit.image(Root, "rbxassetid://139894671778338", if i % 2 == 0 then Kit.GOLD else v1)

            v19.ScaleType = Enum.ScaleType.Stretch
            table.insert(t5, {
                Image = v19,
                Angle = (i - 1) * 360 / 8 + v9:NextNumber(-16, 16),
                Length = v9:NextNumber(t3[1], t3[2]),
                Width = v9:NextNumber(t4[1], t4[2]),
                Opacity = v9:NextNumber(0.3, 0.55)
            })
        end

        local v20 = Kit.glow(Root, v1)
        local v21 = Kit.image(Root, p4.Icon or "")

        v21.ZIndex = 3

        local v22 = Kit.glow(Root, v1)

        v22.ZIndex = 5

        local v23, v24, v25 = Kit.text(Root, "DAY " .. tostring(p4.Day) .. "!", Kit.GOLD, 0.1)

        v23.Rotation = -4
        v23.ZIndex = 6

        local v26, v27, v28 = Kit.text(Root, p4.Detail or "", v2, 0.09)

        v26.ZIndex = 6

        local function dot(p6, p7) -- line: 99
            -- upvalues: Root (copy), Kit (copy)
            local v29 = Kit.new("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Visible = false,
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = p6,
                ZIndex = p7
            }, Root)

            Kit.new("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }, v29)

            return v29
        end

        local t7 = {}

        for _ = 1, 12 do
            table.insert(t7, {
                Image = dot(if v9:NextNumber() < 0.5 then v1 else v2, 2),
                At = v9:NextNumber(0.05, 0.45),
                Drift = Vector2.new(v9:NextNumber(-0.05, 0.05), v9:NextNumber(0.02, 0.08)),
                Size = v9:NextNumber(0.007, 0.013),
                Life = v9:NextNumber(0.35, 0.5)
            })
        end

        local t9 = {}

        for _ = 1, 18 do
            local v30 = v9:NextNumber(0, 6.283185307179586)

            table.insert(t9, {
                Image = dot(if v9:NextNumber() < 0.5 then Kit.GOLD else v2, 4),
                Dir = Vector2.new(math.cos(v30), (math.sin(v30))),
                Speed = v9:NextNumber(0.5, 1.1),
                Size = v9:NextNumber(0.008, 0.015),
                Life = v9:NextNumber(0.45, 0.65)
            })
        end

        local t11 = {}

        if p4.Home == "Cash" then
            for _ = 1, 10 do
                table.insert(t11, {
                    Image = Kit.image(Root, v15),
                    Start = 1.55 + v9:NextNumber(0, 0.2),
                    Offset = Vector2.new(v9:NextNumber(-0.08, 0.08), v9:NextNumber(-0.06, 0.06)),
                    Arc = v9:NextNumber(0.05, 0.16),
                    Spin = v9:NextNumber(9, 15)
                })
            end
        end

        p5.Sounds = {
            {
                At = 0.45,
                Name = "Magical_Pop",
                Volume = 0.25
            },
            {
                At = 2,
                Name = "Popping",
                Volume = 0.25
            }
        }
        p5.EndAt = 2.45

        local v31, v32

        local function pathAt(p8) -- line: 153
            -- upvalues: v31 (ref), v32 (ref), Kit (copy), v3 (copy)
            local v33 = Kit.outQuad(Kit.phase(p8, 0, 0.45))

            return v31:Lerp(v3, v33) - Vector2.new(0, math.sin(3.141592653589793 * v33) * 0.16), Kit.lerp(v32, 0.24, v33), v33
        end

        p5.Pose = function(p9) -- line: 158
            -- upvalues: p5 (copy), v16 (copy), v17 (copy), t5 (copy), v20 (copy), v21 (copy), v22 (copy), v23 (copy), v24 (copy), v25 (copy), v26 (copy), v27 (copy), v28 (copy), t7 (copy), t9 (copy), t11 (copy), v31 (ref), v32 (ref), pathAt (copy), v12 (ref), p4 (copy), HideAll (copy), Kit (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy)
            if not v31 then
                local v36, v37 = Kit.anchorOf(p5, p4.From)

                v31 = v36 or v4
                v32 = math.max(v37 or 0.08, 0.05)
                HideAll.Push("DailyBurst", { p5.Gui })
                task.delay(1.55, HideAll.Pop, "DailyBurst")
            end

            if p9 >= 1.55 then
                HideAll.Pop("DailyBurst")
            end

            local v39, v40 = Kit.anchorOf(p5, v12)
            local v41, v42, v43 = pathAt(p9)
            local v44 = p9 - 0.45
            local v45

            if v44 >= 0 then
                v45 = math.exp(v44 * -10) * 0.12 * math.cos(v44 * 14) + 1
                v41 += Vector2.new(0, math.sin(v44 * 4) * 0.008)
            else
                v45 = 1
            end

            local v50 = Kit.inOutSine(Kit.phase(p9, 1.55, 0.45))
            local v51 = Kit.phase(p9, 1.55, 0.15)
            local v52 = Kit.clamp01(p9 / 0.06)

            if v50 > 0 then
                if not v39 or not v40 then
                    v41 += Vector2.new(0, 0.6 * v50)
                    v52 *= 1 - v50
                else
                    v41 = v41:Lerp(v39, v50) - Vector2.new(0, math.sin(3.141592653589793 * v50) * 0.1)
                    v42 = Kit.lerp(v42, v40 * 0.85, v50)
                    v52 *= 1 - Kit.clamp01((v50 - 0.85) / 0.15)
                end
            end

            v21.Visible = v52 > 0
            Kit.place(p5, v21, v41, v42 * v45)
            v21.Rotation = -30 * (1 - v43)
            v21.ImageTransparency = 1 - v52

            local v55 = Kit.phase(p9, 0.42000000000000004, 0.25)
            local v56 = v52 * (1 - v50)

            v16.BackgroundTransparency = 1 - 0.5 * Kit.phase(p9, 0, 0.45) * (1 - v50)
            v17.Visible = v56 > 0
            Kit.place(p5, v17, v3, 1.008)
            v17.ImageTransparency = 1 - 0.6 * v56 * v55

            local v57 = if v44 >= 0 then math.exp(v44 * -6) else 0

            v20.Visible = v56 > 0
            Kit.place(p5, v20, v41, v42 * 2.2 * (v57 * 0.3 + 1))
            v20.ImageTransparency = 1 - math.min(0.3 + 0.3 * v55 + v57 * 0.4, 1) * v56

            for _, v60 in ipairs(t5) do
                local v61 = v60.Angle + p9 * 18
                local v62 = math.rad(v61)
                local v64 = math.max(v60.Length * Kit.outBack(v55), 0.001)
                local Image = v60.Image

                if v55 > 0 then
                    Image.Visible = v50 < 1
                else
                    Image.Visible = false
                end

                Kit.place(p5, v60.Image, v41 + Vector2.new(math.sin(v62), -math.cos(v62)) * (v42 * 0.3 + v64 / 2), v60.Width, v64)
                v60.Image.Rotation = v61 + 180
                v60.Image.ImageTransparency = 1 - v60.Opacity * v55 * (1 - v50)
            end

            for _, v65 in ipairs(t7) do
                local v66 = p9 - v65.At
                local v67 = v66 >= 0 and v66 <= v65.Life

                v65.Image.Visible = v67

                if v67 then
                    local v68 = pathAt(v65.At)

                    Kit.place(p5, v65.Image, v68 + v65.Drift * v66 / v65.Life, v65.Size)
                    v65.Image.BackgroundTransparency = 1 - 0.9 * (1 - v66 / v65.Life)
                end
            end

            for _, v69 in ipairs(t9) do
                local v70 = p9 - 0.45
                local v71 = v70 >= 0 and v70 <= v69.Life

                v69.Image.Visible = v71

                if v71 then
                    local v74 = v69.Dir * v69.Speed * (1 - math.exp(v70 * -5)) / 5

                    Kit.place(p5, v69.Image, v3 + v69.Dir * 0.24 * 0.3 + v74, v69.Size)
                    v69.Image.BackgroundTransparency = 1 - 0.95 * (1 - v70 / v69.Life)
                end
            end

            for _, v75 in ipairs(t11) do
                local v76 = Kit.phase(p9, v75.Start, 0.45)
                local v77 = v75.Start <= p9 and v76 < 1 and v39 ~= nil

                v75.Image.Visible = v77

                if v77 and v39 and v40 then
                    local v78 = Kit.inOutSine(v76)
                    local v81 = (v3 + v75.Offset):Lerp(v39, v78) - Vector2.new(0, v75.Arc * math.sin(3.141592653589793 * v78))
                    local v82 = Kit.lerp(0.045, v40 * 0.8, v78)
                    local v86 = math.max(math.abs((math.cos(v75.Spin * p9))), 0.2)

                    Kit.place(p5, v75.Image, v81, v82 * v86, v82)
                    v75.Image.ImageTransparency = 0
                end
            end

            v22.Visible = v39 ~= nil and p9 >= 2

            if v39 and v40 and p9 >= 2 then
                Kit.place(p5, v22, v39, v40 * 2.6)
                v22.ImageTransparency = 1 - math.exp((p9 - 2) * -10) * 0.8
            end

            local v89 = Kit.phase(p9, 0.45, 0.14)
            local v90 = p9 - 0.5900000000000001
            local v91 = Kit.lerp(2.2, 1, v89 * v89)

            if v90 >= 0 then
                v91 *= 1 - math.exp(v90 * -16) * 0.05 * math.cos(v90 * 20)
            end

            Kit.place(p5, v23, v3 + v5, 0.48, 0.08)
            v25.Scale = v91
            Kit.fadeText(v23, v24, if p9 < 0.45 then 1 else math.max(1 - Kit.phase(p9, 0.45, 0.05), v51))
            Kit.place(p5, v26, v3 + v6, 0.77, 0.055)
            v28.Scale = Kit.lerp(1.4, 1, Kit.outBack(Kit.phase(p9, 0.5700000000000001, 0.22)))
            Kit.fadeText(v26, v27, if p9 < 0.5700000000000001 then 1 else math.max(1 - Kit.phase(p9, 0.5700000000000001, 0.08), v51))
        end
    end)
end

return t1
