-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PondDecorConfig = require(ReplicatedStorage.Shared.Config.PondDecorConfig)
local PondStallConfig = require(ReplicatedStorage.Shared.Config.PondStallConfig)
local t1 = {}
local t2 = {}
local t3 = {}
local t4 = {}

local function finite(p1) -- line: 59
    if type(p1) == "number" and p1 == p1 then
        return math.abs(p1) < 1e999
    end

    return false
end

local function fixed(p2) -- line: 63
    local v1 = string.format("%.3f", p2)

    if v1 == "-0.000" then
        return "0.000"
    end

    return v1
end

local function short(p3) -- line: 68
    local gsub = string.gsub
    local v2 = string.format("%.3f", p3)

    if v2 == "-0.000" then
        v2 = "0.000"
    end

    return (gsub(v2, "%.?0+$", ""))
end

function t1.Prefab(p4) -- line: 72
    -- upvalues: ReplicatedStorage (copy)
    if type(p4) == "string" then
        local v3 = ReplicatedStorage.Prefabs.Items.Pond:FindFirstChild(p4)

        if v3 and v3:IsA("Model") and v3:FindFirstChild("Hitbox") then
            return v3
        end
    end

    return nil
end

function t1.HitboxSize(p5) -- line: 83
    -- upvalues: t1 (copy), t2 (copy)
    local v4 = t2[p5]

    if v4 then
        return v4
    end

    local v5 = t1.Prefab(p5)

    if not v5 then
        return nil
    end

    local Size = v5.Hitbox.Size

    t2[p5] = Size

    return Size
end

function t1.Slots(p6) -- line: 97
    -- upvalues: t1 (copy), t3 (copy)
    local v6 = t3[p6]

    if v6 then
        return v6
    end

    local v7 = t1.Prefab(p6)

    if not v7 then
        return {}
    end

    local t5 = {}

    for _, child in ipairs(v7:GetChildren()) do
        if child:IsA("Folder") and child.Name ~= "DefaultColor" then
            table.insert(t5, child.Name)
        end
    end

    table.sort(t5)
    t3[p6] = t5

    return t5
end

function t1.Snap(p7, p8) -- line: 117
    return math.round(p7 / p8) * p8
end

function t1.SnapYaw(p9) -- line: 121
    -- upvalues: PondDecorConfig (copy), t1 (copy)
    return t1.Snap(p9, PondDecorConfig.RotateSnap) % 360
end

function t1.Footprint(p10, p11, p12, p13, p14) -- line: 125
    -- upvalues: t1 (copy)
    local v9 = t1.HitboxSize(p10)

    if not v9 then
        return nil
    end

    local v10 = math.rad(p13)
    local v11 = math.cos(v10)
    local v12 = math.sin(v10)
    local v13 = v9.X / 2
    local v14 = v9.Z / 2

    return {
        X = p11,
        Z = p12,
        XX = v11,
        XZ = -v12,
        ZX = v12,
        ZZ = v11,
        HalfX = v13,
        HalfZ = v14,
        Radius = math.sqrt(v13 * v13 + v14 * v14),
        Bottom = p14,
        Top = p14 + v9.Y
    }
end

function t1.PartFootprint(p15) -- line: 148
    local CFrame, Size = p15.CFrame, p15.Size
    local X, Z = CFrame.RightVector.X, CFrame.RightVector.Z
    local X2, Z2 = CFrame.ZVector.X, CFrame.ZVector.Z
    local v17 = math.sqrt(X * X + Z * Z)
    local v19 = math.sqrt(X2 * X2 + Z2 * Z2)
    local v20, v21

    if v17 > 0 then
        v20 = X / v17
        v21 = Z / v17
    else
        v20 = 1
        v21 = 0
    end

    local v22, v23

    if v19 > 0 then
        v22 = X2 / v19
        v23 = Z2 / v19
    else
        v22 = 0
        v23 = 1
    end

    local v24 = Size.X / 2
    local v25 = Size.Z / 2

    return {
        X = CFrame.Position.X,
        Z = CFrame.Position.Z,
        XX = v20,
        XZ = v21,
        ZX = v22,
        ZZ = v23,
        HalfX = v24,
        HalfZ = v25,
        Radius = math.sqrt(v24 * v24 + v25 * v25),
        Bottom = CFrame.Position.Y - Size.Y / 2,
        Top = CFrame.Position.Y + Size.Y / 2
    }
end

function t1.HitboxCFrame(p16) -- line: 180
    local v28 = math.atan2(-p16.XZ, p16.XX)

    return CFrame.new(p16.X, (p16.Bottom + p16.Top) / 2, p16.Z) * CFrame.Angles(0, v28, 0)
end

local function reach(p17, p18, p19) -- line: 185
    return p17.HalfX * math.abs(p17.XX * p18 + p17.XZ * p19) + p17.HalfZ * math.abs(p17.ZX * p18 + p17.ZZ * p19)
end

local function separated(p20, p21, p22, p23, p24, p25) -- line: 190
    return math.abs(p22 * p24 + p23 * p25) >= p20.HalfX * math.abs(p20.XX * p24 + p20.XZ * p25) + p20.HalfZ * math.abs(p20.ZX * p24 + p20.ZZ * p25) + (p21.HalfX * math.abs(p21.XX * p24 + p21.XZ * p25) + p21.HalfZ * math.abs(p21.ZX * p24 + p21.ZZ * p25)) - 0.01
end

function t1.Overlaps(p26, p27) -- line: 194
    if p26.Top <= p27.Bottom + 0.01 or p27.Top <= p26.Bottom + 0.01 then
        return false
    end

    local v41 = p27.X - p26.X
    local v42 = p27.Z - p26.Z
    local v43 = p26.Radius + p27.Radius

    if v41 * v41 + v42 * v42 >= v43 * v43 then
        return false
    end

    local XX, XZ = p26.XX, p26.XZ
    local v53 = math.abs(v41 * XX + v42 * XZ) >= p26.HalfX * math.abs(p26.XX * XX + p26.XZ * XZ) + p26.HalfZ * math.abs(p26.ZX * XX + p26.ZZ * XZ) + (p27.HalfX * math.abs(p27.XX * XX + p27.XZ * XZ) + p27.HalfZ * math.abs(p27.ZX * XX + p27.ZZ * XZ)) - 0.01
    local v54

    if v53 then
        v54 = v53
    else
        local ZX, ZZ = p26.ZX, p26.ZZ
        local v64 = math.abs(v41 * ZX + v42 * ZZ) >= p26.HalfX * math.abs(p26.XX * ZX + p26.XZ * ZZ) + p26.HalfZ * math.abs(p26.ZX * ZX + p26.ZZ * ZZ) + (p27.HalfX * math.abs(p27.XX * ZX + p27.XZ * ZZ) + p27.HalfZ * math.abs(p27.ZX * ZX + p27.ZZ * ZZ)) - 0.01

        if v64 then
            v54 = v64
        else
            local XX, XZ = p27.XX, p27.XZ
            local v74 = math.abs(v41 * XX + v42 * XZ) >= p26.HalfX * math.abs(p26.XX * XX + p26.XZ * XZ) + p26.HalfZ * math.abs(p26.ZX * XX + p26.ZZ * XZ) + (p27.HalfX * math.abs(p27.XX * XX + p27.XZ * XZ) + p27.HalfZ * math.abs(p27.ZX * XX + p27.ZZ * XZ)) - 0.01

            if v74 then
                v54 = v74
            else
                local ZX, ZZ = p27.ZX, p27.ZZ

                v54 = math.abs(v41 * ZX + v42 * ZZ) >= p26.HalfX * math.abs(p26.XX * ZX + p26.XZ * ZZ) + p26.HalfZ * math.abs(p26.ZX * ZX + p26.ZZ * ZZ) + (p27.HalfX * math.abs(p27.XX * ZX + p27.XZ * ZZ) + p27.HalfZ * math.abs(p27.ZX * ZX + p27.ZZ * ZZ)) - 0.01
            end
        end
    end

    return not v54
end

local function bucketKey(p28, p29) -- line: 211
    return p28 * 65536 + p29
end

local function groundAt(p30, p31, p32) -- line: 215
    local v85 = math.floor(p31 / 8)
    local v87 = math.floor(p32 / 8)
    local v88 = p30[v85 * 65536 + v87]

    if not v88 then
        return nil
    end

    local Top

    for _, v89 in ipairs(v88) do
        local v90 = p31 - v89.CX
        local v91 = p32 - v89.CZ

        if math.abs(v90 * v89.RX + v91 * v89.RZ) <= v89.HX and math.abs(v90 * v89.BX + v91 * v89.BZ) <= v89.HZ and (not Top or Top < v89.Top) then
            Top = v89.Top
        end
    end

    return Top
end

function t1.GroundAt(p33, p34, p35) -- line: 232
    -- upvalues: groundAt (copy)
    return (groundAt(p33.Buckets, p34, p35))
end

function t1.MakeSite(p36, p37, p38) -- line: 236
    -- upvalues: t1 (copy)
    local t8 = {}

    for _, v94 in ipairs(p37) do
        local CFrame = v94.CFrame
        local v95 = v94.Size / 2
        local RightVector, ZVector = CFrame.RightVector, CFrame.ZVector
        local t9 = {
            CX = CFrame.X,
            CZ = CFrame.Z,
            RX = RightVector.X,
            RZ = RightVector.Z,
            BX = ZVector.X,
            BZ = ZVector.Z,
            HX = v95.X + 0.01,
            HZ = v95.Z + 0.01,
            Top = CFrame.Y + v95.Y
        }
        local v98 = math.abs(RightVector.X) * v95.X + math.abs(CFrame.UpVector.X) * v95.Y + math.abs(ZVector.X) * v95.Z + 0.01
        local v101 = math.abs(RightVector.Z) * v95.X + math.abs(CFrame.UpVector.Z) * v95.Y + math.abs(ZVector.Z) * v95.Z + 0.01

        for i = math.floor((CFrame.X - v98) / 8), math.floor((CFrame.X + v98) / 8) do
            for j = math.floor((CFrame.Z - v101) / 8), math.floor((CFrame.Z + v101) / 8) do
                local v108 = i * 65536 + j
                local v109 = t8[v108]

                if not v109 then
                    v109 = {}
                    t8[v108] = v109
                end

                table.insert(v109, t9)
            end
        end
    end

    local t10 = {}

    for _, v110 in ipairs(p38) do
        table.insert(t10, t1.PartFootprint(v110))
    end

    return {
        Origin = p36,
        Buckets = t8,
        Obstacles = t10
    }
end

function t1.Site(p39) -- line: 273
    -- upvalues: t1 (copy)
    local Decoration = p39:FindFirstChild("Decoration")
    local Origin = Decoration and Decoration:FindFirstChild("Origin")
    local BuildArea = Decoration and Decoration:FindFirstChild("BuildArea")

    if not Origin or not BuildArea then
        return nil
    end

    local t11 = {}

    for _, child in ipairs(BuildArea:GetChildren()) do
        if child:IsA("BasePart") then
            table.insert(t11, child)
        end
    end

    local t12 = {}
    local Interactable = p39:FindFirstChild("Interactable")
    local _ipairs = ipairs
    local v112 = if Interactable then Interactable:GetDescendants() else {}

    for _, v113 in _ipairs(v112) do
        if v113:IsA("BasePart") and v113.Name == "Hitbox" and v113.Parent and v113.Parent.Parent == Interactable then
            table.insert(t12, v113)
        end
    end

    return t1.MakeSite(Origin.Position, t11, t12)
end

function t1.EntryFootprint(p40, p41) -- line: 296
    -- upvalues: PondDecorConfig (copy), t1 (copy), groundAt (copy)
    local v114 = t1.Footprint(p40.Name, p41.Origin.X + p40.X, p41.Origin.Z + p40.Z, p40.R, 0)

    if not v114 then
        return nil
    end

    local Buckets = p41.Buckets
    local HalfX, HalfZ = v114.HalfX, v114.HalfZ
    local v115 = PondDecorConfig.Mounts[p40.Name]
    local v116 = v115 and t1.HitboxSize(v115.On)

    if v116 then
        local v117 = math.min(v116.X, v116.Z) / 2 * 0.7

        HalfX = math.min(HalfX, v117)
        HalfZ = math.min(HalfZ, v117)
    end

    local v120 = math.max(1, (math.ceil(HalfX * 2 / 1)))
    local v123 = math.max(1, (math.ceil(HalfZ * 2 / 1)))
    local X, Z, XX, XZ = v114.X, v114.Z, v114.XX, v114.XZ
    local ZX, ZZ = v114.ZX, v114.ZZ
    local n1 = 1e999
    local n2 = (-1e999)

    for i = 0, v120 do
        local v124 = (i / v120 * 2 - 1) * HalfX
        local v125 = X + XX * v124
        local v126 = Z + XZ * v124

        for j = 0, v123 do
            local v127 = (j / v123 * 2 - 1) * HalfZ
            local v128 = groundAt(Buckets, v125 + ZX * v127, v126 + ZZ * v127)

            if not v128 then
                return nil
            end

            n1 = math.min(n1, v128)
            n2 = math.max(n2, v128)

            if n2 - n1 > 0.3 then
                return nil
            end
        end
    end

    v114.Bottom = n2
    v114.Top += n2

    return v114
end

function t1.Blocked(p42, p43) -- line: 334
    -- upvalues: t1 (copy)
    for _, v129 in ipairs(p43.Obstacles) do
        if t1.Overlaps(p42, v129) then
            return true
        end
    end

    return false
end

local function sameSpot(p44, p45) -- line: 343
    if math.abs(p44.X - p45.X) < 0.01 then
        return math.abs(p44.Z - p45.Z) < 0.01
    end

    return false
end

function t1.Joined(p46, p47) -- line: 347
    -- upvalues: PondDecorConfig (copy)
    local v132 = PondDecorConfig.Mounts[p46.Name]

    if v132 and p47.Name == v132.On then
        return true
    end

    local v133 = PondDecorConfig.Mounts[p47.Name]

    return v133 ~= nil and p46.Name == v133.On
end

function t1.Host(p48, p49) -- line: 356
    -- upvalues: PondDecorConfig (copy)
    local v134 = PondDecorConfig.Mounts[p48.Name]

    if v134 then
        for v135, v136 in ipairs(p49) do
            if v136 ~= p48 and type(v136) == "table" and v136.Name == v134.On and type(v136.X) == "number" and type(v136.Z) == "number" and math.abs(p48.X - v136.X) < 0.01 and math.abs(p48.Z - v136.Z) < 0.01 then
                return v135
            end
        end
    end

    return nil
end

function t1.ValidId(p50) -- line: 370
    if type(p50) == "number" and p50 % 1 == 0 and p50 >= 1 then
        return p50 < 2147483648
    end

    return false
end

function t1.ValidEntry(p51) -- line: 374
    -- upvalues: PondDecorConfig (copy), t1 (copy)
    if type(p51) ~= "table" or not t1.HitboxSize(p51.Name) then
        return false
    end

    local X = p51.X

    if type(X) == "number" and X == X and math.abs(X) < 1e999 then
        local Z = p51.Z

        if type(Z) == "number" and Z == Z and math.abs(Z) < 1e999 then
            local R = p51.R

            if type(R) == "number" and R == R and math.abs(R) < 1e999 then
                if not (math.abs(p51.X) > 1000) and not (math.abs(p51.Z) > 1000) and not (p51.R < 0) and not (p51.R >= 360) then
                    if p51.Id ~= nil and not t1.ValidId(p51.Id) then
                        return false
                    end

                    if p51.Colors ~= nil then
                        if type(p51.Colors) ~= "table" then
                            return false
                        end

                        local v139 = t1.Slots(p51.Name)

                        for v140, v141 in pairs(p51.Colors) do
                            if not table.find(v139, v140) or type(v141) ~= "number" or not PondDecorConfig.Palette[v141] then
                                return false
                            end
                        end
                    end

                    return true
                end

                return false
            end
        end
    end

    return false
end

function t1.Clean(p52) -- line: 402
    -- upvalues: t1 (copy)
    local t13 = {
        Name = p52.Name,
        X = p52.X,
        Z = p52.Z,
        R = p52.R
    }

    if t1.ValidId(p52.Id) then
        t13.Id = p52.Id
    end

    if p52.Colors and next(p52.Colors) then
        t13.Colors = {}

        for v142, v143 in pairs(p52.Colors) do
            t13.Colors[v142] = v143
        end
    end

    return t13
end

function t1.Fits(p53, p54, p55, p56, p57) -- line: 416
    -- upvalues: PondDecorConfig (copy), t1 (copy)
    local v144 = if p57 then p57(p53) else t1.EntryFootprint(p53, p56)

    if not v144 then
        return false, "Area"
    end

    if t1.Blocked(v144, p56) then
        return false, "Blocked"
    end

    if PondDecorConfig.Mounts[p53.Name] and not t1.Host(p53, p55) then
        return false, "Mount"
    end

    local X, Z = p56.Origin.X, p56.Origin.Z

    for v145, v146 in ipairs(p55) do
        if v145 ~= p54 and type(v146) == "table" and type(v146.X) == "number" and type(v146.Z) == "number" and not t1.Joined(p53, v146) then
            local v147 = t1.HitboxSize(v146.Name)

            if v147 then
                local v148 = X + v146.X - v144.X
                local v149 = Z + v146.Z - v144.Z
                local v151 = v144.Radius + math.sqrt(v147.X * v147.X + v147.Z * v147.Z) / 2 + 0.01

                if not (v148 * v148 + v149 * v149 >= v151 * v151) then
                    local v152 = if p57 then p57(v146) else t1.EntryFootprint(v146, p56)

                    if v152 and t1.Overlaps(v144, v152) then
                        return false, "Overlap"
                    end
                end
            end
        end
    end

    return true
end

function t1.Validate(p58, p59, p60) -- line: 452
    -- upvalues: PondDecorConfig (copy), t1 (copy)
    if type(p58) ~= "table" then
        return false, "Layout"
    end

    local n3 = 0

    for _ in pairs(p58) do
        n3 += 1
    end

    if n3 ~= #p58 then
        return false, "Layout"
    end

    if PondDecorConfig.MaxPerLayout < n3 then
        return false, "Full"
    end

    local t14 = {}

    for _, v153 in ipairs(p58) do
        if not t1.ValidEntry(v153) then
            return false, "Entry"
        end

        t14[v153.Name] = (t14[v153.Name] or 0) + 1

        local v154 = if type(p59) == "table" then tonumber(p59[v153.Name]) else nil

        if t14[v153.Name] > (v154 or 0) then
            return false, "Owned"
        end
    end

    local t15 = {}
    local t16 = {}
    local t17 = {}

    for v156, v157 in ipairs(p58) do
        local v158 = t1.EntryFootprint(v157, p60)

        if not v158 then
            return false, "Area"
        end

        if t1.Blocked(v158, p60) then
            return false, "Blocked"
        end

        if PondDecorConfig.Mounts[v157.Name] and not t1.Host(v157, p58) then
            return false, "Mount"
        end

        local Radius = v158.Radius

        for i = math.floor((v158.X - Radius) / 8), math.floor((v158.X + Radius) / 8) do
            for j = math.floor((v158.Z - Radius) / 8), math.floor((v158.Z + Radius) / 8) do
                local v165 = i * 65536 + j
                local v166 = t16[v165]

                if not v166 then
                    v166 = {}
                    t16[v165] = v166
                end

                for _, v167 in ipairs(v166) do
                    if t17[v167] ~= v156 then
                        t17[v167] = v156

                        if not t1.Joined(v157, p58[v167]) and t1.Overlaps(v158, t15[v167]) then
                            return false, "Overlap"
                        end
                    end
                end

                table.insert(v166, v156)
            end
        end

        t15[v156] = v158
    end

    return true
end

function t1.Paint(p61, p62) -- line: 516
    -- upvalues: PondDecorConfig (copy)
    for v168, v169 in pairs(p62 or {}) do
        local v170 = p61:FindFirstChild(v168)
        local v171 = PondDecorConfig.Palette[v169]

        if v170 and v171 then
            for _, descendant in ipairs(v170:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Color = v171
                end
            end
        end
    end
end

function t1.Place(p63, p64) -- line: 530
    -- upvalues: PondDecorConfig (copy), t1 (copy)
    local v172 = p63.Hitbox.CFrame:ToObjectSpace(p63:GetPivot())
    local v173 = PondDecorConfig.Sink[p63.Name] or PondDecorConfig.Sink.Default
    local v174 = PondDecorConfig.Mounts[p63.Name]
    local v175 = if v174 then v174.Lift else 0

    p63:PivotTo(CFrame.new(0, v175 - v173, 0) * t1.HitboxCFrame(p64) * v172)
end

local function prepare(p65) -- line: 538
    -- upvalues: t4 (copy)
    if t4[p65] then
        return
    end

    t4[p65] = true

    for _, descendant in ipairs(p65:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CanTouch = false
            descendant.CanQuery = false
        end
    end
end

function t1.Build(p66, p67) -- line: 551
    -- upvalues: t1 (copy), prepare (copy)
    local v176 = t1.Prefab(p66.Name)

    if not v176 then
        return nil
    end

    prepare(v176)

    local clone = v176:Clone()

    t1.Paint(clone, p66.Colors)
    t1.Place(clone, p67)

    return clone
end

function t1.Key(p68) -- line: 563
    local Colors = p68.Colors
    local v177

    if type(Colors) == "table" and next(p68.Colors) then
        local t18 = {}

        for v178, v179 in pairs(p68.Colors) do
            table.insert(t18, v178 .. "=" .. tostring(v179))
        end

        table.sort(t18)
        v177 = table.concat(t18, ",")
    else
        v177 = ""
    end

    local format = string.format
    local Name, X = p68.Name, p68.X
    local v181 = string.format("%.3f", X)

    if v181 == "-0.000" then
        v181 = "0.000"
    end

    local Z = p68.Z
    local v182 = string.format("%.3f", Z)

    if v182 == "-0.000" then
        v182 = "0.000"
    end

    local R = p68.R
    local v183 = string.format("%.3f", R)

    if v183 == "-0.000" then
        v183 = "0.000"
    end

    return format("%s|%s|%s|%s|%s", Name, v181, v182, v183, v177)
end

function t1.Encode(p69, p70) -- line: 576
    -- upvalues: HttpService (copy), t1 (copy)
    local t19 = {}
    local t20 = {}
    local t21 = {}
    local t22 = {}

    for _, v184 in ipairs(p69) do
        if t1.ValidEntry(v184) and not string.find(v184.Name, "[|;,=\n]") then
            local v185 = t20[v184.Name]

            if not v185 then
                table.insert(t19, v184.Name)
                v185 = #t19
                t20[v184.Name] = v185
            end

            local v186 = tostring(v185)
            local X = v184.X
            local gsub = string.gsub
            local v187 = string.format("%.3f", X)

            if v187 == "-0.000" then
                v187 = "0.000"
            end

            local v188 = gsub(v187, "%.?0+$", "")
            local Z = v184.Z
            local gsub2 = string.gsub
            local v189 = string.format("%.3f", Z)

            if v189 == "-0.000" then
                v189 = "0.000"
            end

            local v190 = gsub2(v189, "%.?0+$", "")
            local R = v184.R
            local gsub3 = string.gsub
            local v191 = string.format("%.3f", R)

            if v191 == "-0.000" then
                v191 = "0.000"
            end

            local t23 = {
                v186,
                v188,
                v190,
                (gsub3(v191, "%.?0+$", ""))
            }

            for v193, v194 in pairs(v184.Colors or {}) do
                if not string.find(v193, "[|;,=\n]") then
                    table.insert(t23, v193 .. "=" .. tostring(v194))
                end
            end

            if v184.Id then
                local v196 = tostring(v184.Id)

                table.insert(t23, "#" .. v196)

                if t1.ValidDisplay(p70 and p70[v196]) then
                    table.insert(t22, v184.Id)
                end
            end

            table.insert(t21, table.concat(t23, ","))
        end
    end

    local v198 = table.concat(t19, "|") .. "\n" .. table.concat(t21, ";")

    if #t22 > 0 then
        table.sort(t22)

        local t24 = {}

        for _, v199 in ipairs(t22) do
            local v200 = p70[tostring(v199)]
            local Data = v200.Data

            table.insert(t24, {
                v199,
                v200.Name,
                Data.Size,
                Data.Mutation or "",
                Data.Midas or 0,
                Data.SellMod or 0
            })
        end

        v198 ..= "\n" .. HttpService:JSONEncode(t24)
    end

    return v198
end

function t1.Decode(p71) -- line: 617
    -- upvalues: HttpService (copy), t1 (copy)
    local t26 = {}
    local t27 = {}
    local v201, v202, v203 = string.match(p71, "^([^\n]*)\n([^\n]*)\n?(.*)$")

    if v201 then
        local v204 = string.split(v201, "|")

        for _, v205 in ipairs(string.split(v202, ";")) do
            local v206 = string.split(v205, ",")
            local t28 = {
                Name = v204[tonumber(v206[1]) or 0],
                X = tonumber(v206[2]),
                Z = tonumber(v206[3]),
                R = tonumber(v206[4])
            }

            for i = 5, #v206 do
                local v211 = string.match(v206[i], "^#(%d+)$")

                if v211 then
                    t28.Id = tonumber(v211)
                else
                    local v212, v213 = string.match(v206[i], "^(.+)=(%d+)$")

                    if v212 then
                        t28.Colors = t28.Colors or {}
                        t28.Colors[v212] = tonumber(v213)
                    end
                end
            end

            if t28.Name and t28.X and t28.Z and t28.R then
                table.insert(t26, t28)
            end
        end

        if v203 ~= "" then
            local function v214() -- line: 649
                -- upvalues: v203 (copy), HttpService (copy)
                return HttpService:JSONDecode(v203)
            end

            local ok, result = pcall(v214)

            if ok and type(result) == "table" then
                for _, v215 in ipairs(result) do
                    local v216 = t1.DisplayRow(v215)

                    if v216 then
                        t27[tostring(v215[1])] = v216
                    end
                end
            end
        end
    end

    return t26, t27
end

function t1.DisplayRow(p72) -- line: 664
    -- upvalues: t1 (copy)
    local v218, v219

    if type(p72) == "table" and t1.ValidId(p72[1]) then
        if type(p72[2]) == "string" then
            local v221 = p72[3]

            v218 = type(v221) == "number" and v221 == v221 and math.abs(v221) < 1e999
            v219 = false
        else
            v219 = true
        end
    else
        v219 = true
    end

    if v219 or not v218 then
        return nil
    end

    local v222 = p72[4]
    local v224 = tonumber(p72[5])
    local v226 = tonumber(p72[6])
    local t29 = {
        Type = "Fish",
        Name = p72[2]
    }
    local t30 = {
        Size = p72[3]
    }

    if type(v222) ~= "string" or v222 == "" then
        v222 = nil
    end

    t30.Mutation = v222
    t30.Midas = if not (type(v224) == "number" and v224 == v224 and math.abs(v224) < 1e999) or v224 == 0 then nil else v224
    t30.SellMod = if not (type(v226) == "number" and v226 == v226 and math.abs(v226) < 1e999) or v226 == 0 then nil else v226
    t29.Data = t30

    return t29
end

function t1.ValidDisplay(p73) -- line: 681
    if type(p73) == "table" and type(p73.Name) == "string" and type(p73.Data) == "table" then
        local Size = p73.Data.Size

        if type(Size) == "number" and Size == Size then
            return math.abs(Size) < 1e999
        end
    end

    return false
end

function t1.DisplayCopy(p74) -- line: 688
    local v227 = if type(p74.Data) == "table" then p74.Data else {}
    local Mutation = v227.Mutation

    if type(Mutation) ~= "string" or Mutation == "" then
        Mutation = if type(v227.Mutations) == "table" then v227.Mutations[1] else nil
    end

    local v228 = tonumber(v227.Size)
    local v229 = tonumber(v227.Midas)
    local v230 = tonumber(v227.SellMod)
    local t31 = {
        Type = "Fish",
        Name = p74.Name
    }

    if type(v228) ~= "number" or v228 ~= v228 or not (math.abs(v228) < 1e999) then
        v228 = 1
    end

    t31.Data = {
        Size = v228,
        Mutation = if type(Mutation) ~= "string" then nil else Mutation,
        Midas = if type(v229) ~= "number" or v229 ~= v229 or not (math.abs(v229) < 1e999) then nil else v229,
        SellMod = if type(v230) ~= "number" or v230 ~= v230 or not (math.abs(v230) < 1e999) then nil else v230
    }

    return t31
end

function t1.NewData() -- line: 707
    -- upvalues: PondDecorConfig (copy), t1 (copy)
    local t33 = {}
    local t34 = {}

    for _, v231 in ipairs(PondDecorConfig.Starter) do
        table.insert(t33, t1.Clean(v231))
        t34[v231.Name] = (t34[v231.Name] or 0) + 1
    end

    local t35 = {
        t33
    }

    for _ = 2, PondDecorConfig.Layouts do
        table.insert(t35, {})
    end

    return {
        Selected = 1,
        NextId = 1,
        Owned = t34,
        Sellable = {},
        Layouts = t35,
        Displays = {}
    }
end

function t1.SellPrice(p75) -- line: 720
    -- upvalues: PondDecorConfig (copy), PondStallConfig (copy)
    local v232 = PondStallConfig.PriceOf(p75)

    return if v232 then math.floor(v232 * PondDecorConfig.SellShare) else nil
end

function t1.Paid(p76, p77, p78) -- line: 725
    local v234 = type(p76) == "table" and tonumber(p76[p77]) or 0

    if p78 <= v234 then
        return p78
    end

    if v234 >= 1 then
        return (math.floor(v234))
    end

    return 0
end

function t1.Stored(p79) -- line: 736
    -- upvalues: PondStallConfig (copy)
    local n4 = 0

    for v236, v237 in pairs(p79) do
        if PondStallConfig.PriceOf(v236) then
            n4 += tonumber(v237) or 0
        end
    end

    return n4
end

function t1.Placed(p80, p81) -- line: 746
    local n5 = 0

    for _, v238 in ipairs(p80) do
        local _ipairs = ipairs
        local v239 = if type(v238) == "table" then v238 else {}
        local n6 = 0

        for _, v240 in _ipairs(v239) do
            if type(v240) == "table" and v240.Name == p81 then
                n6 += 1
            end
        end

        n5 = math.max(n5, n6)
    end

    return n5
end

return t1
