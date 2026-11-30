-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local LocalizationService = game:GetService("LocalizationService")
local PlayerGui = game.Players.LocalPlayer.PlayerGui

PlayerGui:WaitForChild("BackpackGui")

local Players = game:GetService("Players")
local v1

if Players.LocalPlayer == nil then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
end

local v2

local function getTranslator() -- line: 18
    -- upvalues: LocalizationService (copy), PlayerGui (copy), v2 (ref)
    if v2 == nil then
        v2 = PlayerGui.CoreScriptLocalization:GetTranslator(LocalizationService.RobloxLocaleId)
    end

    return v2
end

local t1 = {}

local function getTranslatorForLocale(p1) -- line: 28
    -- upvalues: PlayerGui (copy), t1 (copy)
    local v3 = t1[p1]

    if v3 then
        return v3
    end

    local Translator = PlayerGui.CoreScriptLocalization:GetTranslator(p1)

    t1[p1] = Translator

    return Translator
end

local function formatByKeyWithFallback(p2, p3, p4) -- line: 40
    -- upvalues: v1 (copy)
    local function v4() -- line: 41
        -- upvalues: p2 (copy), p3 (copy), p4 (copy)
        return p4:FormatByKey(p2, p3)
    end

    local ok, result = pcall(v4)

    if ok then
        return result
    end

    return v1:FormatByKey(p2, p3)
end

return {
    FormatByKey = function(_, p6, p7) -- FormatByKey | line: 54
        -- upvalues: LocalizationService (copy), PlayerGui (copy), v2 (ref)
        if v2 == nil then
            v2 = PlayerGui.CoreScriptLocalization:GetTranslator(LocalizationService.RobloxLocaleId)
        end

        return v2:FormatByKey(p6, p7)
    end,
    FormatByKeyForLocale = function(_, p9, p10, p11) -- FormatByKeyForLocale | line: 62
        -- upvalues: PlayerGui (copy), t1 (copy)
        local v5 = t1[p10]

        if not v5 then
            v5 = PlayerGui.CoreScriptLocalization:GetTranslator(p10)
            t1[p10] = v5
        end

        return v5:FormatByKey(p9, p11)
    end
}
