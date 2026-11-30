-- Saved by UniversalSynSaveInstance (Join to Copy Games) https://discord.gg/wx4ThpAsmw

-- https://lua.expert

local RunService = game:GetService("RunService")
local t1 = {
    AnimationId = "rbxassetid://116392691773910",
    FadeIn = 0.12,
    FadeOut = 0.2
}

function t1.ResolveAnimationId() -- line: 22
    -- upvalues: RunService (copy), t1 (copy)
    if t1.AnimationId ~= "" then
        return t1.AnimationId
    end

    if not RunService:IsStudio() then
        return nil
    end

    if t1.PreviewId == nil then
        local function v1() -- line: 30
            return game:GetService("AnimationClipProvider"):RegisterAnimationClip(script.Clip)
        end

        local ok, result = pcall(v1)

        t1.PreviewId = if ok then result else false

        if not ok then
            warn(string.format("[PotionDrink] Studio preview failed: %s", (tostring(result))))
        end
    end

    return t1.PreviewId or nil
end

return t1
