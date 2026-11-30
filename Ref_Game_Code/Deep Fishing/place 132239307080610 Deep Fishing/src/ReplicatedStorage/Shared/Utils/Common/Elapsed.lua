-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Math = require(ReplicatedStorage.Shared.Modules.Math)

local function getComponents(p1) -- line: 11
    return math.floor(p1 / 86400), math.floor(p1 % 86400 / 3600), math.floor(p1 % 3600 / 60), p1 % 60
end

local function isUnderMinute(p2, p3, p4, p5) -- line: 19
    if p2 + p3 + p4 == 0 then
        return p5 < 60
    end

    return false
end

local t1 = {
    Digital = function(p6) -- Digital | line: 24
        local v7 = math.floor(p6 / 86400)
        local v9 = math.floor(p6 % 86400 / 3600)
        local v11 = math.floor(p6 % 3600 / 60)
        local v12 = p6 % 60

        return string.format("%s%s%s%s", v7 ~= 0 and string.format("%02d:", v7) or "", v9 ~= 0 and string.format("%02d:", v9) or "", v11 ~= 0 and string.format("%02d:", v11) or "", v7 + v9 + v11 == 0 and v12 < 60 and string.format("00:%02d", v12) or string.format("%02d", v12))
    end,
    ShortFull = function(p7) -- ShortFull | line: 37
        local v14 = math.floor(p7 / 86400)
        local v16 = math.floor(p7 % 86400 / 3600)
        local v18 = math.floor(p7 % 3600 / 60)
        local _ = p7 % 60

        return string.format("%s%02dh %02dm", v14 ~= 0 and string.format("%02dd ", v14) or "", v16, v18)
    end,
    Full = function(p8) -- Full | line: 45
        local v20 = math.floor(p8 / 86400)
        local v22 = math.floor(p8 % 86400 / 3600)
        local v24 = math.floor(p8 % 3600 / 60)
        local v25 = p8 % 60
        local format = string.format
        local v26 = v20 ~= 0 and string.format("%02dd ", v20) or ""
        local v27, v28

        if v20 == 0 and v22 == 0 then
            v28 = false
        else
            local v29 = string.format("%02dh ", v22)

            if v29 then
                v27 = v29
                v28 = true
            else
                v28 = false
            end
        end

        if not v28 then
            v27 = ""
        end

        local v30, v31

        if v20 == 0 and v22 == 0 and v24 == 0 then
            v31 = false
        else
            local v32 = string.format("%02dm ", v24)

            if v32 then
                v30 = v32
                v31 = true
            else
                v31 = false
            end
        end

        if not v31 then
            v30 = ""
        end

        return format("%s%s%s%02ds", v26, v27, v30, v25)
    end,
    Short = function(p9) -- Short | line: 56
        local v33 = math.floor(p9)
        local v35 = math.floor(v33 / 86400)
        local v37 = math.floor(v33 % 86400 / 3600)
        local v39 = math.floor(v33 % 3600 / 60)
        local v40 = v33 % 60
        local t2 = {}

        for _, v41 in ipairs({
                { v35, "d" },
                { v37, "h" },
                { v39, "m" },
                { v40, "s" }
            }) do
            if v41[1] ~= 0 then
                table.insert(t2, string.format("%d%s", v41[1], v41[2]))
            end
        end

        if #t2 > 0 then
            return (table.concat(t2, " "))
        end

        return "0s"
    end,
    Default = function(p10) -- Default | line: 67
        local v45 = math.floor(p10 / 86400)
        local v47 = math.floor(p10 % 86400 / 3600)
        local v49 = math.floor(p10 % 3600 / 60)
        local v50 = p10 % 60

        return string.format("%s%s%s%s", v45 ~= 0 and string.format("%02d:", v45) or "", v47 ~= 0 and string.format("%02d:", v47) or "", v49 ~= 0 and string.format("%02d:", v49) or "", v45 + v47 + v49 == 0 and v50 < 60 and tostring(v50) .. "s" or string.format("%02d", v50))
    end,
    Elapsed = function(p11) -- Elapsed | line: 80
        -- upvalues: Math (copy)
        if p11 < 0.001 then
            return string.format("%sus", (tostring(Math.Round(p11 * 1E+06, 0))))
        end

        if p11 < 1 then
            return string.format("%sms", (tostring(Math.Round(p11 * 1000, 2))))
        end

        return string.format("%ss", (tostring(Math.Round(p11, 3))))
    end
}

return function(p12, p13) -- line: 91
    -- upvalues: t1 (copy)
    if typeof(p12) == "number" then
        return t1[p13 or "Default"](p12)
    end

    return ""
end
