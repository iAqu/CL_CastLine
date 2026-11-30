-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)
local t1 = {}
local v1 = Color3.fromRGB(150, 220, 255)
local v2 = Color3.fromRGB(235, 250, 255)
local v3 = Color3.fromRGB(255, 245, 210)
local t2 = {
    BoatBottle = {
        Style = "Breach",
        ExitAt = 1.7,
        Tint = v1
    },
    Default = {
        Style = "Spin",
        ExitAt = 1.35,
        Tint = Kit.GOLD
    }
}
local v4 = Vector2.new(0, -0.06)
local v5 = Vector2.new(0, 0.25)
local t3 = {
    {
        Drop = 0,
        Amp = 0.016,
        Thick = 0.006,
        Opacity = 0.9,
        Color = v2
    },
    {
        Drop = 0.028,
        Amp = 0.012,
        Thick = 0.0045,
        Opacity = 0.6,
        Color = v1
    },
    {
        Drop = 0.052,
        Amp = 0.009,
        Thick = 0.0035,
        Opacity = 0.35,
        Color = v1
    }
}

local function find(p1, ...) -- line: 92
    for _, v7 in ipairs({ ... }) do
        p1 = p1 and p1:FindFirstChild(v7)
    end

    return p1
end

local function smoothPoints(p2) -- line: 100
    local t4 = {}

    for v8, v9 in ipairs(p2) do
        local v10 = p2[v8 - 1] or v9
        local v11 = ((p2[v8 + 1] or v9) - v10) / 6

        table.insert(t4, Path2DControlPoint.new(UDim2.fromScale(v9.X, v9.Y), UDim2.fromScale(-v11.X, -v11.Y), UDim2.fromScale(v11.X, v11.Y)))
    end

    return t4
end

local function entrance(p3, p4) -- line: 115
    -- upvalues: Kit (copy), v4 (copy)
    if p3 == "Breach" then
        local v14 = Kit.phase(p4, 0.14, 0.5)

        if v14 <= 0 then
            return v4 + Vector2.new(0, 0.4), 1, 1, 0, 0
        end

        local v15

        if v14 < 0.6 then
            local v16 = Kit.outQuad(v14 / 0.6)

            v15 = Kit.lerp(0.4, -0.08, v16)
        else
            v15 = Kit.lerp(-0.08, 0, Kit.inOutSine((v14 - 0.6) / 0.4))
        end

        local v17 = p4 - 0.64
        local v18 = if v17 > 0 then math.sin(v17 * 7) * 8 * math.exp(v17 * -3) else 0
        local v22 = if v17 > 0 then math.sin(v17 * 6) * 0.01 * math.exp(v17 * -2) else 0
        local v26 = -360 * (1 - Kit.outQuad(v14))

        return v4 + Vector2.new(0, v15 + v22), 1, 1, v26 + v18, Kit.clamp01(v14 / 0.12)
    end

    local v27 = Kit.phase(p4, 0, 0.36)
    local v28 = Kit.outBack(v27)

    return v4, v28, v28, Kit.lerp(220, 0, Kit.outQuad(v27)), Kit.phase(p4, 0, 0.1)
end

local function extraPose(p5, p6) -- line: 141
    -- upvalues: Kit (copy)
    local v29 = Kit.phase(p6, p5.Start, 0.42)

    if v29 <= 0 then
        return nil, 0, 0
    end

    local v30 = if v29 < 0.6 then Kit.lerp(0.16, -0.05, Kit.outQuad(v29 / 0.6)) else Kit.lerp(-0.05, 0, Kit.inOutSine((v29 - 0.6) / 0.4))
    local v32 = math.max(p6 - (p5.Start + 0.42), 0)
    local v33 = Kit.clamp01(v32 / 0.3)
    local v36 = 0.008 * v33 * math.sin(v32 * 5 + p5.Phase)
    local v39 = 6 * v33 * math.sin(v32 * 4 + p5.Phase)
    local v40 = p5.Side * -360 * (1 - Kit.outQuad(v29))

    return p5.Rest + Vector2.new(0, v30 + v36), v40 + v39, Kit.clamp01(v29 / 0.12)
end

function t1.Play(p7, p8, p9, p10, p11) -- line: 162
    -- upvalues: Kit (copy), v1 (copy), v2 (copy), v3 (copy), t2 (copy), v4 (copy), v5 (copy), t3 (copy), find (copy), smoothPoints (copy), entrance (copy), extraPose (copy)
    local v41 = p7.Content.Item:FindInfo(p8)

    if not v41 or v41.Kind == "Egg" and p7.Egg:Play(p8, v41, p9, p11) then
        return
    end

    local v42 = t2[v41.Kind] or t2.Default
    local v43 = string.upper(p10 or v41.UIName or p8) .. (if p9 > 1 then " x" .. p9 else "")

    Kit.Play(p7, "PurchaseDelivery", function(p12) -- line: 173
        -- upvalues: p7 (copy), p9 (copy), p11 (copy), v41 (copy), v43 (copy), v42 (copy), Kit (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), t3 (copy), find (copy), smoothPoints (copy), entrance (copy), extraPose (copy)
        local v44 = Random.new()
        local Root = p12.Root
        local Inventory = find(Kit.playerGui(), "HUD", "Footer", "Hotbar", "Inventory")
        local v45 = if v42.Style == "Breach" then math.min(p9, Kit.MAX_SHOWN) - 1 else 0
        local v46 = v42.ExitAt + v45 * 0.03
        local v47 = v46 + 0.45
        local v48 = v45 * 0.055 + 0.95
        local v49 = Kit.glow(Root, Color3.new(0, 0, 0))
        local v50 = Kit.glow(Root, v42.Tint)
        local v51 = Kit.new("Frame", {
            BackgroundTransparency = 1,
            Visible = false,
            ZIndex = 3,
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, Root)
        local v52 = Kit.image(v51, "")

        v52.Size = UDim2.fromScale(1, 1)
        v52.Position = UDim2.fromScale(0.5, 0.5)
        v52.Visible = true
        v52.ZIndex = 3
        v52.Image = p7.Content.Images:Icon(v41, v52)

        local v53 = Kit.image(v51, v52.Image, Color3.new(1, 1, 1))

        v53.Size = UDim2.fromScale(1, 1)
        v53.Position = UDim2.fromScale(0.5, 0.5)
        v53.Visible = true
        v53.ZIndex = 4

        local v54 = Kit.new("UIGradient", {
            Rotation = 30,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.42, 1),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(0.58, 1),
                NumberSequenceKeypoint.new(1, 1)
            }),
            Offset = Vector2.new(-1, 0)
        }, v53)
        local v55

        if v42.Style == "Breach" then
            v55 = 0.85
        elseif v42.Style == "Spin" then
            v55 = 0.55
        end

        local v56 = Kit.glow(Root, v42.Tint)

        v56.ZIndex = 5

        local v57, v58, v59 = Kit.text(Root, v43, Color3.new(1, 1, 1), 0.09)

        v57.ZIndex = 6
        v57.TextColor3 = v42.Tint:Lerp(Color3.new(1, 1, 1), 0.55)

        local v60, v61, v62

        if p11 then
            local v63, v64, v65 = Kit.text(Root, "x2 BONUS!", Kit.GOLD, 0.1)

            v60 = v63
            v61 = v64
            v62 = v65
            v63.ZIndex = 6
        end

        local t5 = {}

        local function bit(p13, p14) -- line: 233
            -- upvalues: Root (copy), t5 (copy), Kit (copy)
            local v66 = Kit.new("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Visible = false,
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = p13,
                ZIndex = p14.ZIndex or 2
            }, Root)

            Kit.new("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }, v66)
            p14.Image = v66
            table.insert(t5, p14)
        end

        local t6 = {}
        local v67
        local t7 = {}

        if v42.Style == "Breach" then
            local v68 = Kit.glow(Root, v1)

            v67 = v68
            v68.ZIndex = 1

            for v69, v70 in ipairs(t3) do
                local v71 = Kit.new("CanvasGroup", {
                    BackgroundTransparency = 1,
                    GroupTransparency = 1,
                    ZIndex = 5,
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }, Root)

                table.insert(t6, {
                    Group = v71,
                    Path = Kit.new("Path2D", {
                        Color3 = v70.Color
                    }, v71),
                    Line = v70,
                    Phase = v44:NextNumber(0, 6.283185307179586),
                    Speed = v44:NextNumber(4, 6) * (v69 % 2 == 0 and -1 or 1)
                })
            end

            local v72 = v4.Y + 0.13

            for _ = 1, 26 do
                local v74 = math.rad((v44:NextNumber(-62, 62)))
                local v75 = v44:NextNumber(0.6, 1.35)

                bit(if v44:NextNumber() < 0.5 then v2 else v1, {
                    Gravity = 2.6,
                    Stretch = 2.2,
                    ZIndex = 6,
                    Start = 0.14 + v44:NextNumber(0, 0.06),
                    From = Vector2.new(v4.X + v44:NextNumber(-0.07, 0.07), v72),
                    Velocity = Vector2.new(math.sin(v74), -math.cos(v74)) * v75,
                    Size = v44:NextNumber(0.01, 0.02),
                    Life = 0.75 * v44:NextNumber(0.7, 1),
                    Opacity = v44:NextNumber(0.85, 1)
                })
            end

            for _ = 1, 6 do
                bit(v1, {
                    Gravity = 1.6,
                    Stretch = 1.6,
                    Life = 0.45,
                    Opacity = 0.9,
                    Start = 0.64 + v44:NextNumber(0, 0.6),
                    From = v4 + Vector2.new(v44:NextNumber(-0.05, 0.05), 0.0988),
                    Velocity = Vector2.new(0, v44:NextNumber(0, 0.1)),
                    Size = v44:NextNumber(0.007, 0.012)
                })
            end

            local v77 = math.ceil(v45 / 2)
            local v78 = if v77 > 0 then 0.4 / v77 else 0
            local v80 = math.min(0.15, v78 * 1.6)

            for i = 1, v45 do
                local v81 = if i % 2 == 1 then 1 else -1
                local v83 = v4.X + v81 * ((math.ceil(i / 2) - 0.5) * v78 + 0.15)
                local v84 = (i - 1) * 0.055 + 0.4
                local v85 = Kit.image(Root, v52.Image)

                v85.ZIndex = 3
                table.insert(t7, {
                    Image = v85,
                    Side = v81,
                    Size = v80,
                    Start = v84,
                    Leave = v46 - (v45 - i + 1) * 0.04,
                    Rest = Vector2.new(v83, v72 - v80 * 0.3),
                    Phase = v44:NextNumber(0, 6.283185307179586)
                })

                for _ = 1, 6 do
                    local v87 = math.rad((v44:NextNumber(-55, 55)))

                    bit(if v44:NextNumber() < 0.5 then v2 else v1, {
                        Gravity = 2.6,
                        Stretch = 2,
                        ZIndex = 6,
                        Start = v84 + v44:NextNumber(0, 0.04),
                        From = Vector2.new(v83 + v44:NextNumber(-0.03, 0.03), v72),
                        Velocity = Vector2.new(math.sin(v87), -math.cos(v87)) * v44:NextNumber(0.4, 0.85),
                        Size = v44:NextNumber(0.008, 0.014),
                        Life = 0.75 * v44:NextNumber(0.6, 0.85),
                        Opacity = v44:NextNumber(0.8, 1)
                    })
                end
            end
        else
            for _ = 1, 12 do
                local v88 = v44:NextNumber(0, 6.283185307179586)

                bit(v3, {
                    Gravity = 0,
                    Drag = 5,
                    Stretch = 1.8,
                    Opacity = 0.9,
                    ZIndex = 6,
                    Start = v44:NextNumber(0.1, 0.22),
                    From = v4 + Vector2.new(math.cos(v88), (math.sin(v88))) * 0.26 * 0.25,
                    Velocity = Vector2.new(math.cos(v88), (math.sin(v88))) * v44:NextNumber(0.5, 1),
                    Size = v44:NextNumber(0.007, 0.014),
                    Life = v44:NextNumber(0.4, 0.6)
                })
            end
        end

        local t10 = {}

        if v42.Style == "Breach" then
            table.insert(t10, {
                At = 0.08000000000000002,
                Name = "DeliveryBreach"
            })
        else
            table.insert(t10, {
                At = 0.26,
                Name = "DeliveryShine"
            })
        end

        table.insert(t10, {
            Name = "DeliveryArrive",
            At = v47 - 0.1
        })
        p12.Sounds = t10
        p12.EndAt = v47 + 0.25

        p12.Pose = function(p15) -- line: 352
            -- upvalues: p12 (copy), Inventory (copy), v46 (copy), v47 (copy), v48 (copy), v49 (copy), v50 (copy), v51 (copy), v52 (copy), v53 (copy), v54 (copy), v56 (copy), v57 (copy), v58 (copy), v59 (copy), v60 (ref), v61 (ref), v62 (ref), t5 (copy), t6 (copy), v67 (ref), t7 (copy), v55 (ref), v42 (copy), Kit (copy), v4 (copy), v5 (copy), smoothPoints (copy), entrance (copy), extraPose (copy)
            local v89, v90 = Kit.anchorOf(p12, Inventory)
            local v91, v92, v93, v94, v95 = entrance(v42.Style, (math.min(p15, v46)))
            local v96 = Kit.inOutSine(Kit.phase(p15, v46, 0.45))
            local v97 = Kit.phase(p15, v46, 0.15)
            local v98, v99, v100, v101

            if v96 > 0 then
                local v102, v103, v104

                if v89 and v90 then
                    v102 = v91:Lerp(v89, v96) - Vector2.new(0, math.sin(3.141592653589793 * v96) * 0.12)
                    v104 = Kit.lerp(1, v90 * 0.8 / 0.26, v96)
                    v103 = v95 * (1 - Kit.clamp01((v96 - 0.85) / 0.15))
                else
                    v102 = v91 + Vector2.new(0, 0.6 * v96)
                    v103 = v95 * (1 - v96)
                    v104 = 1
                end

                v99 = v102
                v100 = v94 * (1 - v96)
                v98 = v103
                v101 = v104
            else
                v99 = v91
                v100 = v94
                v98 = v95
                v101 = 1
            end

            v51.Visible = v98 > 0
            Kit.place(p12, v51, v99, 0.26 * v92 * v101, 0.26 * v93 * v101)
            v51.Rotation = v100
            v52.ImageTransparency = 1 - v98

            local v107 = if v55 then Kit.phase(p15, v55, 0.45) else 0

            v53.Visible = v107 > 0 and v107 < 1
            v53.ImageTransparency = 1 - 0.55 * v98
            v54.Offset = Vector2.new(Kit.lerp(-1, 1, v107), 0)

            local v109 = Kit.clamp01(v98 * (1 - v96))

            v49.Visible = v109 > 0
            Kit.place(p12, v49, v4, 0.884)
            v49.ImageTransparency = 1 - 0.4 * v109
            v50.Visible = v109 > 0
            Kit.place(p12, v50, v99, v101 * 0.546)
            v50.ImageTransparency = 1 - 0.5 * v109

            for _, v110 in ipairs(t7) do
                local v111, v112, v113 = extraPose(v110, p15)

                if v111 then
                    local v114 = Kit.inOutSine(Kit.phase(p15, v110.Leave, 0.45))
                    local Size = v110.Size

                    if v114 > 0 then
                        if v89 and v90 then
                            v111 = v111:Lerp(v89, v114) - Vector2.new(0, math.sin(3.141592653589793 * v114) * 0.1)
                            Size = Kit.lerp(Size, v90 * 0.8, v114)
                            v113 *= 1 - Kit.clamp01((v114 - 0.85) / 0.15)
                        else
                            v111 += Vector2.new(0, 0.6 * v114)
                            v113 *= 1 - v114
                        end

                        v112 *= 1 - v114
                    end

                    Kit.place(p12, v110.Image, v111, Size)
                    v110.Image.Rotation = v112
                    v110.Image.ImageTransparency = 1 - v113
                end

                local Image = v110.Image

                if v111 ~= nil then
                    Image.Visible = v113 > 0
                else
                    Image.Visible = false
                end
            end

            if #t6 > 0 then
                local v117 = Kit.phase(p15, 0, 0.2)
                local v118 = Kit.phase(p15, v48, 0.4)
                local v119 = v117 * (1 - v118) > 0
                local v120 = v67

                v120.Visible = v119
                Kit.place(p12, v67, v4 + Vector2.new(0, 0.19), 1.15 * (0.75 + 0.25 * v117), 0.22)
                v120.ImageTransparency = 1 - 0.45 * v117 * (1 - v118)

                for _, v121 in ipairs(t6) do
                    v121.Group.Visible = v119

                    if v119 then
                        local Line = v121.Line
                        local v124 = math.exp(math.max(p15 - 0.14, 0) * -5) * 1.6 * (if p15 >= 0.14 then 1 else 0) + 1
                        local t14 = {}

                        for i = 0, 10 do
                            local v125 = i / 10
                            local v127 = math.exp(-((v125 - 0.5) / 0.18) ^ 2)
                            local v130 = 0.5 + Line.Amp * (v127 * (v124 - 1) + 1) * math.sin(v125 * 9 + v121.Speed * p15 + v121.Phase) / 0.1

                            table.insert(t14, Vector2.new(v125, v130))
                        end

                        v121.Path:SetControlPoints((smoothPoints(t14)))
                        v121.Path.Thickness = math.max(1.5, p12.Unit * Line.Thick)
                        Kit.place(p12, v121.Group, v4 + Vector2.new(0, 0.13 + Line.Drop), 1.15 * (0.75 + 0.25 * v117), 0.1)
                        v121.Group.GroupTransparency = 1 - Line.Opacity * v117 * (1 - v118)
                    end
                end
            end

            v56.Visible = v89 ~= nil and v47 <= p15

            if v89 and v90 and v47 <= p15 then
                Kit.place(p12, v56, v89, v90 * 2.4)
                v56.ImageTransparency = 1 - math.exp(-10 * (p15 - v47)) * 0.8
            end

            local v134 = Kit.phase(p15, 0.35, 0.22)

            Kit.place(p12, v57, v4 + v5, 0.78, 0.065)
            v59.Scale = Kit.lerp(1.5, 1, Kit.outBack(v134))
            Kit.fadeText(v57, v58, if p15 < 0.35 then 1 else math.max(1 - Kit.phase(p15, 0.35, 0.08), v97))

            if v60 then
                Kit.place(p12, v60, v4 + v5 + Vector2.new(0, 0.062), 0.504, 0.042)
                v62.Scale = Kit.lerp(1.5, 1, Kit.outBack(Kit.phase(p15, 0.5, 0.22)))
                Kit.fadeText(v60, v61, if p15 < 0.5 then 1 else math.max(1 - Kit.phase(p15, 0.5, 0.08), v97))
            end

            for _, v142 in ipairs(t5) do
                local v143 = p15 - v142.Start
                local v144 = v143 >= 0 and v143 <= v142.Life

                v142.Image.Visible = v144

                if v144 then
                    local v145 = if v142.Drag then v142.Velocity * (1 - math.exp(-v142.Drag * v143)) / v142.Drag else v142.Velocity * v143
                    local v147 = v142.From + v145 + Vector2.new(0, 0.5 * v142.Gravity * v143 * v143)

                    if v142.Sway then
                        v147 += Vector2.new(v142.Sway * math.sin(5 * v143 + v142.Phase), 0)
                    end

                    if v142.Stretch then
                        local v151 = (if v142.Drag then v142.Velocity * math.exp(-v142.Drag * v143) else v142.Velocity) + Vector2.new(0, v142.Gravity * v143)

                        Kit.place(p12, v142.Image, v147, v142.Size, v142.Size * v142.Stretch)
                        v142.Image.Rotation = math.deg((math.atan2(v151.X, -v151.Y)))
                    else
                        Kit.place(p12, v142.Image, v147, v142.Size)
                    end

                    v142.Image.BackgroundTransparency = 1 - v142.Opacity * (1 - v143 / v142.Life)
                end
            end
        end
    end)
end

return t1
