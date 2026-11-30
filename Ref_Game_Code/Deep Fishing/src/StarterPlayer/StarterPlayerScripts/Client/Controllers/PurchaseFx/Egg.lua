-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local Kit = require(script.Parent.Kit)
local t1 = {}
local v1 = Color3.fromRGB(255, 120, 40)
local v2 = Color3.fromRGB(255, 190, 70)
local v3 = Color3.fromRGB(255, 240, 200)
local v4 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 226, 110)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 140, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(235, 45, 45))
})
local v5 = Vector2.new(0, -0.05)
local v6 = Color3.fromRGB(170, 150, 150)
local v7 = Color3.fromRGB(255, 240, 225)
local v8 = Vector2.new(0, 0.31)
local v9 = CFrame.lookAt(Vector3.new(0, 3.5, 26), (Vector3.new(0, 3.5, 0)))

local function find(p1, ...) -- line: 118
    for _, v11 in ipairs({ ... }) do
        p1 = p1 and p1:FindFirstChild(v11)
    end

    return p1
end

local function backOut(p2, p3) -- line: 125
    return (p3 + 1) * (p2 - 1) ^ 3 + 1 + p3 * (p2 - 1) ^ 2
end

local function project(p4, p5) -- line: 130
    -- upvalues: v9 (copy)
    local v12 = v9:PointToObjectSpace(p4)
    local v13 = p5 / 2 / (-v12.Z * 0.2679491924311227)

    return Vector2.new(v12.X * v13, -v12.Y * v13)
end

local function rig(p6) -- line: 139
    for _, descendant in ipairs(p6:GetDescendants()) do
        if descendant:IsA("LuaSourceContainer") then
            descendant:Destroy()
        end
    end

    p6:PivotTo(CFrame.new())

    local t2 = {}
    local t3 = {}
    local t4 = {}

    for _, descendant in ipairs(p6:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true

            local t5 = {
                Part = descendant,
                Rest = descendant.CFrame,
                Size = descendant.Size
            }

            if descendant.Name == "Tail" then
                local v15 = math.floor(descendant.Size.X * 100 + 0.5)

                t4[v15] = t4[v15] or {}
                table.insert(t4[v15], t5)
            else
                table.insert(t2, t5)

                if descendant.Name == "Eye" or descendant.Name == "Pupil" then
                    table.insert(t3, t5)
                end
            end
        end
    end

    local t6 = {}

    for v17 in pairs(t4) do
        table.insert(t6, v17)
    end

    table.sort(t6, function(p7, p8) -- line: 168
        return p8 < p7
    end)

    local t7 = {}

    if #t6 == 0 then
        return t2, t3, t7, nil
    end

    for _, v18 in ipairs(t4[t6[1]]) do
        table.insert(t7, {
            Parts = { v18 },
            Tip = v18
        })
    end

    for i = 2, #t6 do
        local t9 = {}

        for _, v19 in ipairs(t4[t6[i]]) do
            local n1 = 1e999
            local v20

            for _, v21 in ipairs(t7) do
                local Magnitude = (v21.Tip.Rest.Position - v19.Rest.Position).Magnitude

                if Magnitude < n1 then
                    n1 = Magnitude
                    v20 = v21
                end
            end

            table.insert(v20.Parts, v19)
            t9[v20] = v19
        end

        for v22, v23 in pairs(t9) do
            v22.Tip = v23
        end
    end

    local RestPosition, RestPosition2 = t7[1].Parts[1].Rest.Position, t7[1].Parts[1].Rest.Position

    for _, v24 in ipairs(t7) do
        local RestPosition3 = v24.Parts[1].Rest.Position

        if math.abs(RestPosition3.X) < math.abs(RestPosition.X) then
            RestPosition = RestPosition3
        end

        if math.abs(RestPosition3.X) > math.abs(RestPosition2.X) then
            RestPosition2 = RestPosition3
        end
    end

    local v27 = #t7 < 2
    local v28 = if not v27 then math.abs(RestPosition.Y - RestPosition2.Y) < 0.01 else nil

    if v27 or v28 then
        for _, v30 in ipairs(t7) do
            for _, v31 in ipairs(v30.Parts) do
                table.insert(t2, v31)
            end
        end

        return t2, t3, {}, nil
    end

    local v32 = (RestPosition.X ^ 2 + RestPosition.Y ^ 2 - (RestPosition2.X ^ 2 + RestPosition2.Y ^ 2)) / (2 * (RestPosition.Y - RestPosition2.Y))
    local v33 = Vector3.new(0, v32, RestPosition.Z)
    local t10 = {}

    for _, v34 in ipairs(t7) do
        local RestPosition = v34.Parts[1].Rest.Position

        v34.Angle = math.deg((math.atan2(RestPosition.X, RestPosition.Y - v32)))
        table.insert(t10, (math.abs(v34.Angle)))
    end

    table.sort(t10)
    table.sort(t7, function(p9, p10) -- line: 226
        return p9.Angle < p10.Angle
    end)

    for v38, v39 in ipairs(t7) do
        local n2 = 0

        for _, v40 in ipairs(t10) do
            if v40 < math.abs(v39.Angle) - 1 then
                n2 += 1
            end
        end

        v39.Order = v38
        v39.Start = math.floor(n2 / 2 + 0.5) * 0.05 + 0.5
        v39.Lift = (n2 + (v39.Angle > 1 and 1 or 0)) * -0.03
    end

    return t2, t3, t7, v33
end

local function tailTurn(p11, p12, p13) -- line: 246
    -- upvalues: Kit (copy)
    local v42 = 0

    if p11.Start < p12 then
        local v43 = Kit.phase(p12, p11.Start, 0.3)

        v42 = (v43 - 1) ^ 3 * 3.4 + 1 + (v43 - 1) ^ 2 * 2.4
    end

    local v44 = v42 * 0.92 * (1 - p13) + 0.08
    local v47 = 7 * Kit.phase(p12, 0.95, 0.3) * (1 - p13) * math.sin((p12 - 0.95) * 9 - p11.Order * 0.6)

    return p11.Angle * (1 - v44) - v47
end

local function tailFrame(p14, p15, p16) -- line: 253
    return CFrame.new(p15) * CFrame.Angles(0, 0, (math.rad(p16))) * CFrame.new(-p15) * CFrame.new(0, 0, p14.Lift)
end

function t1.Play(p17, p18, p19, p20, p21) -- line: 258
    -- upvalues: Kit (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), find (copy), rig (copy), tailTurn (copy), tailFrame (copy)
    local function v48() -- line: 259
        -- upvalues: p17 (copy), p18 (copy)
        return p17.Content.Item.Egg:GetInstance(p18)
    end

    local ok, result = pcall(v48)

    if not ok or typeof(result) ~= "Instance" or not result:IsA("Model") then
        return false
    end

    local v49 = string.upper(p19.UIName or p18) .. (if p20 > 1 then " x" .. p20 else "")

    Kit.Play(p17, "PurchaseEgg", function(p22) -- line: 266
        -- upvalues: p17 (copy), p19 (copy), p20 (copy), p21 (copy), result (copy), v49 (copy), Kit (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), v9 (copy), find (copy), rig (copy), tailTurn (copy), tailFrame (copy)
        local v50 = Random.new()
        local Root = p22.Root
        local Inventory = find(Kit.playerGui(), "HUD", "Footer", "Hotbar", "Inventory")
        local v51, v52, v53, v54 = rig(result)
        local v55 = v9:PointToObjectSpace((Vector3.new(0, 0, 0)))
        local v56 = 0.28 / (-v55.Z * 0.2679491924311227)
        local v57 = Vector2.new(v55.X * v56, -v55.Y * v56)
        local v58 = Kit.new("Frame", {
            Active = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.new(0, 0, 0)
        }, Root)
        local v59 = Kit.glow(Root, Color3.new(0, 0, 0))

        v59.ZIndex = 1

        local v60 = Kit.glow(Root, v1)

        v60.ZIndex = 2

        local t11 = {}

        for v61 in ipairs(v53) do
            local v63 = Kit.image(Root, "rbxassetid://139894671778338", if v61 % 2 == 0 then v2 else v1)
            local v64 = Kit.image(Root, "rbxassetid://139894671778338", v3)

            for _, v65 in ipairs({ v63, v64 }) do
                v65.ScaleType = Enum.ScaleType.Stretch
                v65.ZIndex = 2
            end

            t11[v61] = {
                {
                    Length = 1,
                    Width = 1,
                    Phase = 0,
                    Image = v63
                },
                {
                    Length = 0.6,
                    Width = 0.45,
                    Phase = 1.3,
                    Image = v64
                }
            }
        end

        local v66 = Kit.new("ViewportFrame", {
            BackgroundTransparency = 1,
            LightDirection = Vector3.new(-0.4, -1, -0.7),
            ImageTransparency = 1,
            Visible = false,
            ZIndex = 3,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Ambient = v6,
            LightColor = v7
        }, Root)

        v66.CurrentCamera = Kit.new("Camera", {
            FieldOfView = 30,
            CFrame = v9
        }, v66)
        result.Parent = v66

        local v67 = Kit.glow(Root, v3)

        v67.ZIndex = 4

        local v68 = Kit.glow(Root, v2)

        v68.ZIndex = 4

        local v69 = Kit.glow(Root, v2)

        v69.ZIndex = 5

        local v70, v71, v72 = Kit.text(Root, v49, Color3.new(1, 1, 1), 0.09)

        v70.ZIndex = 6

        local v73 = Kit.new("UIGradient", {
            Color = v4
        }, v70)
        local v74, v75, v76

        if p21 then
            local v77, v78, v79 = Kit.text(Root, "x2 BONUS!", Kit.GOLD, 0.1)

            v74 = v77
            v75 = v78
            v76 = v79
            v77.ZIndex = 6
        end

        local v80 = math.min(p20, Kit.MAX_SHOWN) - 1
        local t12 = {}

        if v80 > 0 then
            local v81 = p17.Content.Images:Icon(p19, nil)
            local v82 = if v80 > 1 then math.min(0.84 / (v80 - 1), 0.15) else 0
            local v84 = if v80 > 1 then math.min(0.13, v82 * 1.25) else 0.13

            for i = 1, v80 do
                local v86 = (i - (v80 + 1) / 2) * v82
                local v87 = Kit.image(Root, v81)

                v87.ZIndex = 2
                table.insert(t12, {
                    Image = v87,
                    Size = v84,
                    Slot = v5 + Vector2.new(v86, 0.21 - (v86 / 0.42) ^ 2 * 0.05),
                    Side = v86 < 0 and -1 or 1,
                    Phase = v50:NextNumber(0, 6.283185307179586)
                })
            end

            table.sort(t12, function(p23, p24) -- line: 348
                -- upvalues: v5 (copy)
                local v89 = math.abs(p23.Slot.X - v5.X)
                local v91 = math.abs(p24.Slot.X - v5.X)

                if math.abs(v89 - v91) > 1E-06 then
                    return v89 < v91
                end

                return p23.Slot.X < p24.Slot.X
            end)

            for v93, v94 in ipairs(t12) do
                v94.Start = 0.55 + (v93 - 1) * 0.06
                v94.Leave = 1.9 - (v80 - v93 + 1) * 0.04
            end
        end

        local v95 = v5 + v8 + Vector2.new(0, if v80 > 0 then 0.04 else 0)
        local t14 = {}

        local function bit(p25, p26) -- line: 366
            -- upvalues: Root (copy), t14 (copy), Kit (copy)
            local v96 = Kit.new("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Visible = false,
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = p25,
                ZIndex = p26.ZIndex or 4
            }, Root)

            Kit.new("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }, v96)
            p26.Dot = v96
            table.insert(t14, p26)
        end

        local t15 = {
            v1,
            v2,
            v3
        }

        for _ = 1, 14 do
            local v98 = math.rad((if v50:NextNumber() < 0.5 then -1 else 1) * v50:NextNumber(40, 85))

            bit(t15[v50:NextInteger(1, 3)], {
                Start = 0.42,
                Gravity = 1.8,
                Stretch = 1.8,
                Opacity = 1,
                From = v5 + v57 + Vector2.new(v50:NextNumber(-0.03, 0.03), 0),
                Velocity = Vector2.new(math.sin(v98), -math.cos(v98)) * v50:NextNumber(0.45, 0.9),
                Size = v50:NextNumber(0.008, 0.014),
                Life = v50:NextNumber(0.35, 0.55)
            })
        end

        if v54 then
            for _, v99 in ipairs(v53) do
                local v101 = v9:PointToObjectSpace(tailFrame(v99, v54, 0) * v99.Tip.Rest.Position)
                local v102 = 0.28 / (-v101.Z * 0.2679491924311227)
                local v103 = v5 + Vector2.new(v101.X * v102, -v101.Y * v102)
                local v104 = v9:PointToObjectSpace(v54)
                local v105 = 0.28 / (-v104.Z * 0.2679491924311227)
                local v106 = v103 - (v5 + Vector2.new(v104.X * v105, -v104.Y * v105))
                local v107 = if v106.Magnitude > 1E-04 then v106.Unit else Vector2.new(0, -1)

                for _ = 1, 3 do
                    bit(t15[v50:NextInteger(1, 3)], {
                        Gravity = 1.2,
                        Stretch = 2,
                        Opacity = 1,
                        ZIndex = 5,
                        Start = v99.Start + 0.12 + v50:NextNumber(0, 0.05),
                        From = v103,
                        Velocity = (v107 + Vector2.new(v50:NextNumber(-0.35, 0.35), v50:NextNumber(-0.35, 0.35))) * v50:NextNumber(0.35, 0.7),
                        Size = v50:NextNumber(0.008, 0.013),
                        Life = v50:NextNumber(0.4, 0.6)
                    })
                end
            end
        end

        for _ = 1, 12 do
            bit(if v50:NextNumber() < 0.5 then v2 else v1, {
                Gravity = 0,
                ZIndex = 2,
                Start = v50:NextNumber(0.6, 1.52),
                From = v5 + Vector2.new(v50:NextNumber(-0.16, 0.16), v50:NextNumber(-0.08, 0.06)),
                Velocity = Vector2.new(v50:NextNumber(-0.04, 0.04), -v50:NextNumber(0.14, 0.28)),
                Sway = v50:NextNumber(0.008, 0.02),
                Phase = v50:NextNumber(0, 6.283185307179586),
                Size = v50:NextNumber(0.006, 0.012),
                Life = v50:NextNumber(0.7, 1.1),
                Opacity = v50:NextNumber(0.6, 0.95)
            })
        end

        for _, v108 in ipairs(t12) do
            for _ = 1, 4 do
                local v110 = math.rad((v50:NextNumber(-80, 80)))

                bit(t15[v50:NextInteger(1, 3)], {
                    Gravity = 1.6,
                    Stretch = 1.8,
                    Opacity = 1,
                    Start = v108.Start + 0.34,
                    From = v108.Slot + Vector2.new(0, v108.Size * 0.4),
                    Velocity = Vector2.new(math.sin(v110), -math.cos(v110)) * v50:NextNumber(0.25, 0.5),
                    Size = v50:NextNumber(0.007, 0.011),
                    Life = v50:NextNumber(0.3, 0.45)
                })
            end
        end

        local t16 = {}

        for i = 1, 16 do
            local t17 = {
                Start = 1e999,
                Gravity = 0,
                Shrink = true,
                ZIndex = 2,
                Spawn = (i - 1) / 16 * 0.45 * 0.9 + 1.9,
                Velocity = Vector2.new(v50:NextNumber(-0.05, 0.05), v50:NextNumber(-0.05, 0.05)),
                Size = v50:NextNumber(0.02, 0.034),
                Life = v50:NextNumber(0.28, 0.4),
                Opacity = v50:NextNumber(0.75, 0.95)
            }

            bit(t15[v50:NextInteger(1, 3)], t17)
            table.insert(t16, t17)
        end

        p22.Sounds = {
            {
                At = 0,
                Name = "DeliveryEggLand"
            },
            {
                At = 0.31,
                Name = "DeliveryEggFlare"
            },
            {
                At = 1.3,
                Name = "DeliveryEggBlink"
            },
            {
                At = 1.18,
                Name = "DeliveryEggRush"
            },
            {
                At = 2.23,
                Name = "DeliveryEggUnlock"
            }
        }
        p22.EndAt = 2.6

        local v111 = false

        p22.Pose = function(p27) -- line: 471
            -- upvalues: p22 (copy), v50 (copy), Inventory (copy), v51 (copy), v52 (copy), v53 (copy), v54 (copy), v57 (copy), v58 (copy), v59 (copy), v60 (copy), t11 (copy), v66 (copy), v67 (copy), v68 (copy), v69 (copy), v70 (copy), v71 (copy), v72 (copy), v73 (copy), v74 (ref), v75 (ref), v76 (ref), t12 (copy), v95 (copy), t14 (copy), t16 (copy), v111 (ref), Kit (copy), v5 (copy), v9 (copy), tailTurn (copy), tailFrame (copy)
            local v112, v113 = Kit.anchorOf(p22, Inventory)
            local v114 = Kit.phase(p27, 0, 0.42)
            local v115 = p27 - 0.42
            local v116 = Kit.phase(p27, 1.72, 0.16) ^ 2
            local v117, v118, v119, v120, v121, v122, v123

            if v115 < 0 then
                v120 = v5 - Vector2.new(0, 0.75 * (1 - v114 * v114))
                v121 = 0.56
                v123 = 360 * (1 - Kit.outQuad(v114))
                v122 = Kit.phase(p27, 0, 0.08)
            else
                v117 = v115 * -8
                v119 = math.exp(v117) * 0.16
                v117 = v115 * 17
                v121 = 0.56 * (1 - v119 * math.cos(v117))
                v118 = v115 * 2.6
                v123 = math.sin(v118) * 12 * Kit.phase(p27, 0.42, 0.3) * (1 - v116)
                v120 = v5 + Vector2.new(0, 0.03 * v116)
                v122 = 1
            end

            local v124 = Kit.inOutSine(Kit.phase(p27, 1.9, 0.45))
            local v125, v126, v127, v128, v129, v130

            if v124 > 0 then
                local v131, v132, v133

                if v112 and v113 then
                    v127 = v120:Lerp(v112, v124)
                    v119 = Vector2.new
                    v125 = 3.141592653589793 * v124
                    v131 = v127 - v119(0, math.sin(v125) * 0.14)
                    v133 = Kit.lerp(v121, v113 * 1.6, v124)
                    v132 = v122 * (1 - Kit.clamp01((v124 - 0.85) / 0.15))
                else
                    v133 = v121
                    v131 = v120 + Vector2.new(0, 0.6 * v124)
                    v132 = v122 * (1 - v124)
                end

                v129 = v131
                v130 = v133
                v128 = v123 + 360 * v124
                v126 = v132
            else
                v126 = v122
                v129 = v120
                v130 = v121
                v128 = v123
            end

            v127 = Kit.clamp01(v126 * (1 - v124))
            v119 = CFrame.Angles(0, math.rad(v128), 0)

            for _, v134 in ipairs(v51) do
                v134.Part.CFrame = v119 * v134.Rest
            end

            v128 = 0

            local v135, v136, v137, v138, v139, v140, v141, v142, v143, v144

            for v145, v146 in ipairs(v53) do
                v142 = v119 * tailFrame(v146, v54, (tailTurn(v146, p27, v116)))

                for _, v147 in ipairs(v146.Parts) do
                    v147.Part.CFrame = v142 * v147.Rest
                end

                v135 = Kit.phase(p27, v146.Start, 0.3) * (1 - v116)
                v128 += v135 / #v53
                v136 = t11[v145]
                v143 = v142 * v146.Tip.Rest.Position
                v137 = v9:PointToObjectSpace(v143)
                v140 = v130 / 2 / (-v137.Z * 0.2679491924311227)
                v138 = v129 + Vector2.new(v137.X * v140, -v137.Y * v140)
                v139 = v119 * v54
                v140 = v9:PointToObjectSpace(v139)
                v141 = v130 / 2 / (-v140.Z * 0.2679491924311227)
                v142 = v138 - (v129 + Vector2.new(v140.X * v141, -v140.Y * v141))

                if v146.Start <= p27 then
                    v141 = p27 - v146.Start - 0.12
                    v137 = math.max(v141, 0) * -5
                    v144 = math.exp(v137) * 0.35 + 0.6
                else
                    v144 = 0
                end

                v143 = v144 * Kit.clamp01(v135 * 3) * v127
                v144 = v143 > 0 and v142.Magnitude > 0

                for _, v148 in ipairs(v136) do
                    v148.Image.Visible = v144

                    if v144 then
                        v135 = math.sin(p27 * 23 + 2.1 * v145 + v148.Phase) * 0.18 + 1

                        local Image = 0.85 * v148.Length * v142.Magnitude * v135

                        Kit.place(p22, v148.Image, v138 + v142.Unit * (Image / 2), 0.11 * v148.Width * v130 / 0.56, Image)
                        v148.Image.Rotation = math.deg((math.atan2(v142.X, -v142.Y))) + 180
                        v148.Image.ImageTransparency = 1 - v143
                    end
                end
            end

            v118 = Kit.phase(p27, 1.3, 0.16)

            if not (v118 > 0 and v118 < 1) then
                if v111 then
                    v111 = false

                    for _, v152 in ipairs(v52) do
                        v152.Part.Size = v152.Size
                    end
                end
            else
                v111 = true
                v125 = 3.141592653589793 * v118
                v118 = 1 - math.sin(v125) * 0.9

                for _, v153 in ipairs(v52) do
                    v135 = v153.Part
                    v138 = v153.Size.X
                    v144 = v153.Size.Y * v118
                    v143 = v153.Size.Z
                    v135.Size = Vector3.new(v138, v144, v143)
                end
            end

            for _, v154 in ipairs(t12) do
                local v155 = Kit.phase(p27, v154.Start, 0.34)

                v142 = if v154.Start <= p27 then Kit.phase(p27, v154.Start, 0.06) else 0
                v138 = (v5 + Vector2.new(0, 0.02)):Lerp(v154.Slot, Kit.outQuad(v155))
                v144 = Vector2.new
                v140 = 3.141592653589793 * v155
                v136 = v138 - v144(0, math.sin(v140) * 0.12)
                v135 = p27 - (v154.Start + 0.34)
                v138 = v154.Size * Kit.lerp(0.35, 1, Kit.outBack(v155))
                v144 = v154.Side * -360 * (1 - Kit.outQuad(v155))

                if v135 > 0 then
                    v141 = -10 * v135
                    v137 = math.exp(v141) * 0.12
                    v141 = 18 * v135
                    v138 *= 1 - v137 * math.cos(v141)
                    v143 = 5 * Kit.clamp01(v135 / 0.3)
                    v137 = 3 * v135 + v154.Phase
                    v144 = v143 * math.sin(v137)
                end

                v143 = Kit.inOutSine(Kit.phase(p27, v154.Leave, 0.45))

                if v143 > 0 then
                    if v112 and v113 then
                        local v156 = v136:Lerp(v112, v143)

                        v139 = Vector2.new
                        v136 = v156 - v139(0, math.sin(3.141592653589793 * v143) * 0.1)
                        v138 = Kit.lerp(v138, v113 * 0.8, v143)
                        v142 *= 1 - Kit.clamp01((v143 - 0.85) / 0.15)
                    else
                        v136 += Vector2.new(0, 0.6 * v143)
                        v142 *= 1 - v143
                    end

                    v144 *= 1 - v143
                end

                v154.Image.Visible = v142 > 0

                if v142 > 0 then
                    Kit.place(p22, v154.Image, v136, v138)
                    v154.Image.Rotation = v144
                    v154.Image.ImageTransparency = 1 - v142
                end
            end

            v66.Visible = v126 > 0
            Kit.place(p22, v66, v129, v130)
            v66.ImageTransparency = 1 - v126
            v58.BackgroundTransparency = 1 - 0.45 * Kit.phase(p27, 0.21999999999999997, 0.2) * (1 - v124)
            v125 = v9:PointToObjectSpace(v119 * (v54 or Vector3.new(0, 3.5, 0)))

            local v158 = v130 / 2 / (-v125.Z * 0.2679491924311227)

            v126 = v129 + Vector2.new(v125.X * v158, -v125.Y * v158)
            v60.Visible = v127 > 0
            Kit.place(p22, v60, v126, (v128 * 0.55 + 0.45) * 1 * v130 / 0.56)
            v60.ImageTransparency = 1 - 0.55 * v127 * (v128 * 0.6 + 0.4)
            v119 = Kit.clamp01(v114 * (1 - v124))
            v59.Visible = v119 > 0
            Kit.place(p22, v59, v5 + v57, 0.24 * (0.4 + 0.6 * v114), 0.0528)
            v59.ImageTransparency = 1 - 0.35 * v119
            v117 = v115 >= 0 and v115 < 0.5
            v67.Visible = v117

            if v67.Visible then
                Kit.place(p22, v67, v5 + v57, v115 * 0.4 + 0.45)
                v158 = v115 * -8
                v67.ImageTransparency = 1 - math.exp(v158) * 0.8
            end

            v119 = p27 - 1.88
            v117 = v119 >= 0 and v119 < 0.4
            v68.Visible = v117

            if v68.Visible then
                v118 = Kit.place
                v135 = v9:PointToObjectSpace((Vector3.new(0, 3.5, 0)))
                v126 = v130 / 2 / (-v135.Z * 0.2679491924311227)
                v118(p22, v68, v129 + Vector2.new(v135.X * v126, -v135.Y * v126), v130 * 0.5 / 0.56)
                v158 = v119 * -9
                v68.ImageTransparency = 1 - math.exp(v158) * 0.75
            end

            v117 = v112 ~= nil and p27 >= 2.35
            v69.Visible = v117

            if v112 and v113 and p27 >= 2.35 then
                Kit.place(p22, v69, v112, v113 * 2.4)
                v158 = (p27 - 2.35) * -10
                v69.ImageTransparency = 1 - math.exp(v158) * 0.8
            end

            v119 = Kit.phase(p27, 0.62, 0.22)
            Kit.place(p22, v70, v95, 0.8400000000000001, 0.07)
            v72.Scale = Kit.lerp(1.5, 1, Kit.outBack(v119))
            v118 = Kit.fadeText

            if p27 < 0.62 then
                v125 = 1
            else
                v158 = 1 - Kit.phase(p27, 0.62, 0.08)
                v142 = Kit.phase
                v125 = math.max(v158, v142(p27, 1.9, 0.15))
            end

            v118(v70, v71, v125)

            if v74 then
                Kit.place(p22, v74, v95 + Vector2.new(0, 0.066), 0.54, 0.045)

                local fadeText = v76

                fadeText.Scale = Kit.lerp(1.5, 1, Kit.outBack(Kit.phase(p27, 0.77, 0.22)))
                fadeText = Kit.fadeText

                local v159 = v74
                local v160 = v75
                local v161

                if p27 < 0.77 then
                    v161 = 1
                else
                    v158 = 1 - Kit.phase(p27, 0.77, 0.08)
                    v142 = Kit.phase
                    v161 = math.max(v158, v142(p27, 1.9, 0.15))
                end

                fadeText(v159, v160, v161)
            end

            v73.Offset = Vector2.new(math.sin(6.283185307179586 * p27 / 1.6) * 0.5, 0)

            for _, v162 in ipairs(t16) do
                if not v162.From and v162.Spawn <= p27 and v124 > 0 then
                    v162.From = v129 + Vector2.new(v50:NextNumber(-0.02, 0.02), v50:NextNumber(-0.02, 0.02))
                    v162.Start = p27
                end
            end

            for _, v163 in ipairs(t14) do
                v119 = p27 - v163.Start
                v124 = v163.From ~= nil and v119 >= 0 and v119 <= v163.Life
                v163.Dot.Visible = v124

                if v124 then
                    if v163.Drag then
                        v135 = v163.Velocity
                        v144 = -v163.Drag * v119
                        v128 = v135 * (1 - math.exp(v144)) / v163.Drag
                    else
                        v128 = v163.Velocity * v119
                    end

                    v130 = v163.From + v128 + Vector2.new(0, 0.5 * v163.Gravity * v119 * v119)

                    if v163.Sway then
                        v142 = Vector2.new
                        v136 = v163.Sway
                        v144 = 5 * v119 + v163.Phase
                        v130 += v142(v136 * math.sin(v144), 0)
                    end

                    v128 = if v163.Shrink then v163.Size * (1 - 0.7 * v119 / v163.Life) else v163.Size

                    if v163.Stretch then
                        v129 = v163.Velocity + Vector2.new(0, v163.Gravity * v119)
                        Kit.place(p22, v163.Dot, v130, v128, v128 * v163.Stretch)
                        v142 = v163.Dot
                        v138 = v129.X
                        v144 = -v129.Y
                        v136 = math.atan2(v138, v144)
                        v142.Rotation = math.deg(v136)
                    else
                        Kit.place(p22, v163.Dot, v130, v128)
                    end

                    v163.Dot.BackgroundTransparency = 1 - v163.Opacity * (1 - v119 / v163.Life)
                end
            end
        end
    end)

    return true
end

return t1
