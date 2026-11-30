-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MutationConfig = require(ReplicatedStorage.Shared.Config.MutationConfig)
local t1 = {
    Rainbow = "<font color=\"rgb(0,255,255)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Rainbow]</font>",
    Diamond = "<font color=\"rgb(0,255,255)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Diamond]</font>",
    Frozen = "<font color=\"rgb(137,207,240)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Frozen]</font>",
    Gingerbread = "<font color=\"rgb(210,145,100)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Ginger]</font>",
    Gold = "<font color=\"rgb(255,215,0)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Gold]</font>",
    Galaxy = "<font color=\"rgb(229,99,255)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Galaxy]</font>",
    Santa = "<font color=\"rgb(255,117,107)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Santa]</font>",
    Admin = "<font color=\"rgb(7,55,99)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Admin]</font>",
    Firework = "<font color=\"rgb(255,187,15)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Firework]</font>",
    Bloodmoon = "<font color=\"rgb(214,39,42)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Blood]</font>",
    YinYang = "<font color=\"rgb(160,160,160)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[YinYang]</font>",
    Yin = "<font color=\"rgb(0,0,0)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Yin]</font>",
    Yang = "<font color=\"rgb(222,222,222)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Yang]</font>",
    Toxic = "<font color=\"rgb(31,255,15)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">[Toxic]</font>"
}
local t2 = {
    MIDAS_COLOR = Color3.fromRGB(255, 200, 40),
    MIDAS_TAG = "[Midas]",
    GetMidas = function(p1) -- GetMidas | line: 33
        local v1 = p1 and p1.Data

        v1 = v1 and tonumber(v1.Midas)

        return if v1 and v1 > 1 then v1 else nil
    end,
    BANDAGED_COLOR = Color3.fromRGB(255, 160, 150),
    BANDAGED_TAG = "[Hurt]",
    IsBandaged = function(p2) -- IsBandaged | line: 42
        local v2 = p2 and p2.Data

        return v2 ~= nil and v2.Bandaged == true
    end
}

local function readPrefixFromString(p3) -- line: 47
    local v3 = string.match(p3, "%[([^%]]+)%]")

    if v3 then
        return "[" .. v3 .. "]"
    end

    return ""
end

local function readColorFromString(p4) -- line: 52
    local v4, v5, v6 = string.match(p4, "rgb%((%d+),(%d+),(%d+)%)")

    if v4 and v5 and v6 then
        return Color3.fromRGB(tonumber(v4), tonumber(v5), (tonumber(v6)))
    end

    return Color3.fromRGB(255, 255, 255)
end

local function toRichText(p5, p6) -- line: 60
    return string.format("<font color=\"rgb(%d,%d,%d)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">%s</font>", math.round(p6.R * 255), math.round(p6.G * 255), math.round(p6.B * 255), p5)
end

function t2.GetMutation(p7) -- line: 69
    local v12 = p7 and p7.Data

    if not v12 then
        return nil
    end

    if type(v12.Mutation) == "string" and v12.Mutation ~= "" then
        return v12.Mutation
    end

    local Mutations = v12.Mutations

    return if type(Mutations) == "table" and #Mutations > 0 then Mutations[1] else nil
end

function t2.GetMutationText(p8) -- line: 87
    -- upvalues: MutationConfig (copy), t2 (copy)
    local v13 = t2.GetMutation(p8)
    local v14 = if v13 then MutationConfig.Get(v13) else nil

    if not v13 or not v14 then
        return "", nil
    end

    return string.format("[%s]", v14.Prefix or v13), v14.SurfaceColor
end

t2.GetNonRichText = function(p9, _) -- line: 96
    -- upvalues: t1 (copy), t2 (copy), readColorFromString (copy)
    if not p9.Data then
        return "", Color3.fromRGB(255, 255, 255)
    end

    local v15 = t1[p9.Data.Variation or ""]

    if v15 then
        local v16 = string.match(v15, "%[([^%]]+)%]")

        return if v16 then "[" .. v16 .. "]" else "", readColorFromString(v15)
    end

    local v17, v18 = t2.GetMutationText(p9)

    if v18 then
        return v17, v18
    end

    local v19 = t2.GetMutation(p9)
    local v20 = if v19 then t1[v19] else nil

    if not v20 then
        return "", Color3.fromRGB(255, 255, 255)
    end

    local v21 = string.match(v20, "%[([^%]]+)%]")

    return if v21 then "[" .. v21 .. "]" else "", readColorFromString(v20)
end

t2.GetRichTextPrefix = function(p11, _) -- line: 121
    -- upvalues: t1 (copy), t2 (copy)
    if not p11.Data then
        return ""
    end

    local v22 = t1[p11.Data.Variation or ""]

    if not v22 then
        local v23, v24 = t2.GetMutationText(p11)

        if v24 then
            v22 = string.format("<font color=\"rgb(%d,%d,%d)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">%s</font>", math.round(v24.R * 255), math.round(v24.G * 255), math.round(v24.B * 255), v23)
        else
            local v30 = t2.GetMutation(p11)

            v22 = if v30 then t1[v30] else nil
        end
    end

    local v31

    if t2.GetMidas(p11) then
        local MIDAS_TAG, MIDAS_COLOR = t2.MIDAS_TAG, t2.MIDAS_COLOR

        v31 = string.format("<font color=\"rgb(%d,%d,%d)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">%s</font>", math.round(MIDAS_COLOR.R * 255), math.round(MIDAS_COLOR.G * 255), math.round(MIDAS_COLOR.B * 255), MIDAS_TAG) .. " "
    else
        v31 = ""
    end

    if t2.IsBandaged(p11) then
        local BANDAGED_TAG, BANDAGED_COLOR = t2.BANDAGED_TAG, t2.BANDAGED_COLOR

        v31 = string.format("<font color=\"rgb(%d,%d,%d)\" joins=\"miter\" thickness=\"1\" transparency=\"0\">%s</font>", math.round(BANDAGED_COLOR.R * 255), math.round(BANDAGED_COLOR.G * 255), math.round(BANDAGED_COLOR.B * 255), BANDAGED_TAG) .. " " .. v31
    end

    if v22 then
        return v31 .. v22 .. " "
    end

    return v31
end

return t2
